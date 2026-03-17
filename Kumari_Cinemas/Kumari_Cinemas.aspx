<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Kumari_Cinemas.aspx.cs" Inherits="Kumari_Cinemas.Kumari_Cinemas" %>
<%@ Register assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" namespace="System.Web.UI.DataVisualization.Charting" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">Dashboard</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="PageHeaderContent" runat="server">
    Box Office <span class="text-danger">Dashboard</span>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

    <!-- KPI Cards -->
    <asp:SqlDataSource ID="SqlDataStats" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="System.Data.OracleClient"
        SelectCommand="SELECT (SELECT COUNT(*) FROM TICKET) AS C_TICKETS, (SELECT NVL(SUM(TICKET_PRICE),0) FROM TICKET) AS C_REVENUE, (SELECT COUNT(*) FROM MOVIE) AS C_MOVIES, (SELECT COUNT(*) FROM &quot;USER_3&quot;) AS C_USERS FROM DUAL">
    </asp:SqlDataSource>

    <asp:FormView ID="fvStats" runat="server" DataSourceID="SqlDataStats" RenderOuterTable="false">
        <ItemTemplate>
            <div class="row g-3 mb-4">
                <div class="col-md-3">
                    <div class="card-custom p-4">
                        <div class="d-flex align-items-center gap-3">
                            <div class="rounded-2 bg-danger bg-opacity-10 d-flex align-items-center justify-content-center" style="width:52px;height:52px;flex-shrink:0;">
                                <i class="fas fa-ticket-alt text-danger fs-5"></i>
                            </div>
                            <div>
                                <p class="text-muted fw-bold mb-1 text-uppercase" style="font-size:.7rem;letter-spacing:.5px;">Total Tickets</p>
                                <h2 class="fw-bold mb-0" style="font-size:1.8rem;color:#0f172a;"><%# Eval("C_TICKETS") %></h2>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card-custom p-4">
                        <div class="d-flex align-items-center gap-3">
                            <div class="rounded-2 bg-success bg-opacity-10 d-flex align-items-center justify-content-center" style="width:52px;height:52px;flex-shrink:0;">
                                <i class="fas fa-dollar-sign text-success fs-5"></i>
                            </div>
                            <div>
                                <p class="text-muted fw-bold mb-1 text-uppercase" style="font-size:.7rem;letter-spacing:.5px;">Total Revenue</p>
                                <h2 class="fw-bold mb-0" style="font-size:1.8rem;color:#0f172a;">$<%# Eval("C_REVENUE") %></h2>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card-custom p-4">
                        <div class="d-flex align-items-center gap-3">
                            <div class="rounded-2 bg-warning bg-opacity-10 d-flex align-items-center justify-content-center" style="width:52px;height:52px;flex-shrink:0;">
                                <i class="fas fa-film text-warning fs-5"></i>
                            </div>
                            <div>
                                <p class="text-muted fw-bold mb-1 text-uppercase" style="font-size:.7rem;letter-spacing:.5px;">Active Movies</p>
                                <h2 class="fw-bold mb-0" style="font-size:1.8rem;color:#0f172a;"><%# Eval("C_MOVIES") %></h2>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card-custom p-4">
                        <div class="d-flex align-items-center gap-3">
                            <div class="rounded-2 bg-primary bg-opacity-10 d-flex align-items-center justify-content-center" style="width:52px;height:52px;flex-shrink:0;">
                                <i class="fas fa-users text-primary fs-5"></i>
                            </div>
                            <div>
                                <p class="text-muted fw-bold mb-1 text-uppercase" style="font-size:.7rem;letter-spacing:.5px;">Total Users</p>
                                <h2 class="fw-bold mb-0" style="font-size:1.8rem;color:#0f172a;"><%# Eval("C_USERS") %></h2>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </ItemTemplate>
    </asp:FormView>

    <!-- Charts Row -->
    <div class="row g-4">
        <!-- Top 5 Most Booked Movies -->
        <div class="col-md-8">
            <div class="card-custom p-4" style="height:100%;">
                <div class="d-flex align-items-center mb-4">
                    <i class="fas fa-star text-danger me-2"></i>
                    <h6 class="fw-bold mb-0">Top 5 Most Booked Movies</h6>
                </div>
                <asp:Chart ID="ChartTopMovies" runat="server" DataSourceID="SqlTopMovies" Width="750px" Height="320px">
                    <Series>
                        <asp:Series Name="Bookings" XValueMember="TITLE" YValueMembers="BOOKING_COUNT"
                            ChartType="Column" Color="#c0392b" BorderColor="Transparent"
                            IsValueShownAsLabel="false">
                        </asp:Series>
                    </Series>
                    <ChartAreas>
                        <asp:ChartArea Name="ChartArea1" BackColor="Transparent">
                            <AxisX LineColor="#e2e8f0" MajorGrid-LineColor="Transparent" Interval="1" />
                            <AxisY LineColor="#e2e8f0" MajorGrid-LineColor="#f1f5f9" />
                        </asp:ChartArea>
                    </ChartAreas>
                    <Legends>
                        <asp:Legend Enabled="false" />
                    </Legends>
                </asp:Chart>
                <asp:SqlDataSource ID="SqlTopMovies" runat="server"
                    ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                    ProviderName="System.Data.OracleClient"
                    SelectCommand="SELECT * FROM (SELECT m.TITLE, COUNT(b.BOOKING_ID) AS BOOKING_COUNT FROM MOVIE m JOIN &quot;SHOW&quot; s ON m.MOVIE_ID = s.MOVIE_ID JOIN BOOKING b ON s.SHOW_ID = b.SHOW_ID GROUP BY m.TITLE ORDER BY BOOKING_COUNT DESC) WHERE ROWNUM &lt;= 5">
                </asp:SqlDataSource>
            </div>
        </div>

        <!-- Ticket Status Doughnut -->
        <div class="col-md-4">
            <div class="card-custom p-4" style="height:100%;">
                <div class="d-flex align-items-center mb-4">
                    <i class="fas fa-chart-pie text-danger me-2"></i>
                    <h6 class="fw-bold mb-0">Ticket Status</h6>
                </div>
                <asp:Chart ID="ChartTicketStatus" runat="server" DataSourceID="SqlTicketStatus" Width="360px" Height="300px" Palette="None" PaletteCustomColors="#10b981; #f59e0b; #3b82f6; #6b7280; #ef4444">
                    <Series>
                        <asp:Series Name="Status" XValueMember="STATUS" YValueMembers="CNT"
                            ChartType="Doughnut"
                            CustomProperties="DoughnutRadius=60, PieLabelStyle=Outside"
                            Font="Arial, 9pt"
                            IsValueShownAsLabel="true">
                        </asp:Series>
                    </Series>
                    <ChartAreas>
                        <asp:ChartArea Name="ChartArea1" BackColor="Transparent" />
                    </ChartAreas>
                    <Legends>
                        <asp:Legend Name="Legend1" Docking="Bottom" Alignment="Center" Font="Arial, 10pt" BackColor="Transparent" />
                    </Legends>
                </asp:Chart>
                <asp:SqlDataSource ID="SqlTicketStatus" runat="server"
                    ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                    ProviderName="System.Data.OracleClient"
                    SelectCommand="SELECT SEAT_STATUS AS STATUS, COUNT(*) AS CNT FROM TICKET GROUP BY SEAT_STATUS">
                </asp:SqlDataSource>
            </div>
        </div>
    </div>

</asp:Content>

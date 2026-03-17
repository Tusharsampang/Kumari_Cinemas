<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="TheaterCityHall Movie.aspx.cs" Inherits="Kumari_Cinemas.TheaterCityHall_Movie" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">Theater Movie Report</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="PageHeaderContent" runat="server">
    <i class="fas fa-video text-danger me-2"></i> Theater Movie Report
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    
    <!-- Filters Card -->
    <div class="card-custom p-4 mb-4 border border-light">
        <h6 class="fw-bold mb-3 text-danger"><i class="fas fa-map-marker-alt me-2"></i> Select Theater / City / Hall</h6>
        
        <div class="row g-3 align-items-end">
            <div class="col-md-3">
                <label class="form-label small text-muted text-uppercase fw-bold">City</label>
                <asp:DropDownList ID="ddlCity" runat="server" CssClass="form-select" AutoPostBack="True" DataSourceID="SqlDataCities" DataTextField="THEATRE_CITY" DataValueField="THEATRE_CITY">
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataCities" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="System.Data.OracleClient" SelectCommand="SELECT DISTINCT THEATRE_CITY FROM THEATER ORDER BY THEATRE_CITY"></asp:SqlDataSource>
            </div>
            
            <div class="col-md-4">
                <label class="form-label small text-muted text-uppercase fw-bold">Theater</label>
                <asp:DropDownList ID="ddlTheater" runat="server" CssClass="form-select" AutoPostBack="True" DataSourceID="SqlDataTheaters" DataTextField="THEATRE_NAME" DataValueField="THEATRE_ID">
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataTheaters" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="System.Data.OracleClient" SelectCommand="SELECT THEATRE_ID, THEATRE_NAME FROM THEATER WHERE THEATRE_CITY = :CITY ORDER BY THEATRE_NAME">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="ddlCity" Name="CITY" PropertyName="SelectedValue" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </div>
            
            <div class="col-md-2">
                <label class="form-label small text-muted text-uppercase fw-bold">Hall</label>
                <asp:DropDownList ID="ddlHall" runat="server" CssClass="form-select" DataSourceID="SqlDataHalls" DataTextField="HALL_ID" DataValueField="HALL_ID">
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataHalls" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="System.Data.OracleClient" SelectCommand="SELECT HALL_ID FROM HALL WHERE THEATER_ID = :THEATRE_ID ORDER BY HALL_ID">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="ddlTheater" Name="THEATRE_ID" PropertyName="SelectedValue" Type="Decimal" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </div>
            
            <div class="col-md-3 d-flex gap-2 align-items-end">
                <asp:Button ID="btnGenerate" runat="server" Text="Show Movies &amp; Showtimes" CssClass="btn btn-danger fw-bold flex-grow-1" />
                <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-outline-secondary flex-shrink-0" style="white-space:nowrap;" />
            </div>
        </div>
    </div>

    <div class="row">
        <!-- Movie Schedule Grid -->
        <div class="col-md-8">
            <div class="card-custom p-4 mb-4 border border-light">
                <h6 class="fw-bold mb-4 text-danger"><i class="fas fa-ticket-alt me-2"></i> Current Movie Schedule</h6>
                
                <div class="table-responsive">
                    <asp:GridView ID="gvSchedule" runat="server" AutoGenerateColumns="False" CssClass="table-custom text-nowrap" DataSourceID="SqlDataSchedule" GridLines="None" EmptyDataText="No movies scheduled for this hall right now.">
                        <Columns>
                            <asp:BoundField DataField="TITLE" HeaderText="Movie Title" />
                            <asp:BoundField DataField="GENRE" HeaderText="Genre" />
                            <asp:BoundField DataField="LANGUAGE" HeaderText="Language" />
                            <asp:BoundField DataField="SHOW_DATE" HeaderText="Date" DataFormatString="{0:MMM dd}" />
                            <asp:BoundField DataField="SHOW_TIME" HeaderText="Time" />
                            <asp:BoundField DataField="BASE_PRICE" HeaderText="Price" DataFormatString="Rs. {0:N2}" />
                            <asp:TemplateField HeaderText="Availability">
                                <ItemTemplate>
                                    <span class="badge bg-danger bg-opacity-10 text-danger px-2 py-1"><%# Eval("AVAILABLE_SEATS") %> Seats Left</span>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
                
                <asp:SqlDataSource ID="SqlDataSchedule" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="System.Data.OracleClient" 
                    SelectCommand="SELECT m.TITLE, m.GENRE, m.LANGUAGE, s.SHOW_DATE, s.SHOW_TIME, s.BASE_PRICE, (h.HALL_CAPACITY - COALESCE((SELECT COUNT(*) FROM BOOKING b WHERE b.SHOW_ID = s.SHOW_ID AND b.BOOKING_STATUS = 'Confirmed'), 0)) AS AVAILABLE_SEATS FROM SHOW s JOIN MOVIE m ON s.MOVIE_ID = m.MOVIE_ID JOIN HALL h ON s.HALL_ID = h.HALL_ID WHERE s.HALL_ID = :HALL_ID ORDER BY s.SHOW_DATE, s.SHOW_TIME">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="ddlHall" Name="HALL_ID" PropertyName="SelectedValue" Type="Decimal" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </div>
        </div>
        
        <!-- Hall Information Details -->
        <div class="col-md-4">
            <div class="card-custom p-4 border border-light">
                <h6 class="fw-bold mb-4 text-danger"><i class="fas fa-info-circle me-2"></i> Hall Information</h6>
                
                <asp:FormView ID="fvHallInfo" runat="server" DataSourceID="SqlDataHallInfo" RenderOuterTable="false">
                    <ItemTemplate>
                        <div class="mb-4">
                            <p class="text-uppercase small fw-bold text-muted mb-1">Theater Name</p>
                            <h5 class="fw-bold text-dark"><%# Eval("THEATRE_NAME") %></h5>
                        </div>
                        <div class="mb-4">
                            <p class="text-uppercase small fw-bold text-muted mb-1">City Location</p>
                            <h6 class="fw-bold text-dark"><%# Eval("THEATRE_CITY") %></h6>
                        </div>
                        <div class="mb-4">
                            <p class="text-uppercase small fw-bold text-muted mb-1">Hall Number</p>
                            <h5 class="fw-bold text-danger">Hall #<%# Eval("HALL_TYPE") %></h5>
                        </div>
                        <div>
                            <p class="text-uppercase small fw-bold text-muted mb-1">Total Capacity</p>
                            <h5 class="fw-bold text-dark"><%# Eval("HALL_CAPACITY") %> Seats</h5>
                        </div>
                    </ItemTemplate>
                </asp:FormView>
                
                <asp:SqlDataSource ID="SqlDataHallInfo" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="System.Data.OracleClient" 
                    SelectCommand="SELECT t.THEATRE_NAME, t.THEATRE_CITY, h.HALL_TYPE, h.HALL_CAPACITY FROM HALL h JOIN THEATER t ON h.THEATER_ID = t.THEATRE_ID WHERE h.HALL_ID = :HALL_ID">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="ddlHall" Name="HALL_ID" PropertyName="SelectedValue" Type="Decimal" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </div>

            <div class="card-custom p-4 mt-4">
                <h6 class="fw-bold mb-4 text-danger"><i class="fas fa-chart-line me-2"></i> Show Pricing Trends</h6>
                <asp:Chart ID="ChartPricing" runat="server" DataSourceID="SqlDataSchedule" Width="330px" Height="250px">
                    <Series>
                        <asp:Series Name="Series1" XValueMember="SHOW_DATE" YValueMembers="BASE_PRICE"
                            ChartType="Line" Color="#dc3545" BorderWidth="3" MarkerStyle="Circle" MarkerSize="6">
                        </asp:Series>
                    </Series>
                    <ChartAreas>
                        <asp:ChartArea Name="ChartArea1" BackColor="Transparent">
                            <AxisX LineColor="#e2e8f0" MajorGrid-LineColor="#f1f5f9" LabelStyle-Format="MMM d" />
                            <AxisY Title="Price (Rs.)" LineColor="#e2e8f0" MajorGrid-LineColor="#f1f5f9" />
                        </asp:ChartArea>
                    </ChartAreas>
                </asp:Chart>
            </div>
        </div>
    </div>
</asp:Content>

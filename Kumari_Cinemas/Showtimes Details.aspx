<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Showtimes Details.aspx.cs" Inherits="Kumari_Cinemas.Showtimes_Details" %>
<%@ Register assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" namespace="System.Web.UI.DataVisualization.Charting" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">Manage Showtimes</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="PageHeaderContent" runat="server">Schedule Management</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="AlertPanel" runat="server" Visible="false" CssClass="alert alert-dismissible fade show mb-4" role="alert">
        <asp:Literal ID="AlertMessage" runat="server"></asp:Literal>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </asp:Panel>
    <div class="row">
        <!-- Grid View section -->
        <div class="col-md-8">
            <div class="card-custom p-4 mb-4">
                <h5 class="fw-bold mb-4"><i class="fas fa-clock text-warning me-2"></i> All Showtimes</h5>
                <div class="table-responsive">
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table-custom text-nowrap" DataKeyNames="SHOW_ID" DataSourceID="SqlDataSource1" GridLines="None" AllowPaging="True" PageSize="5" OnRowDeleted="GridView1_RowDeleted" OnRowUpdated="GridView1_RowUpdated">
                        <Columns>
                            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ControlStyle-CssClass="btn btn-sm btn-outline-primary m-1" />
                            <asp:BoundField DataField="SHOW_ID" HeaderText="Show ID" ReadOnly="True" SortExpression="SHOW_ID" />
                            <asp:BoundField DataField="MOVIE_ID" HeaderText="Movie ID" SortExpression="MOVIE_ID" />
                            <asp:BoundField DataField="HALL_ID" HeaderText="Hall ID" SortExpression="HALL_ID" />
                            <asp:BoundField DataField="SHOW_DATE" HeaderText="Date" SortExpression="SHOW_DATE" DataFormatString="{0:d}" />
                            <asp:BoundField DataField="SHOW_TIME" HeaderText="Time" SortExpression="SHOW_TIME" />
                            <asp:BoundField DataField="BASE_PRICE" HeaderText="Base Price" SortExpression="BASE_PRICE" DataFormatString="{0:C}" />
                        </Columns>
                        <PagerStyle CssClass="pagination justify-content-end bg-transparent" />
                    </asp:GridView>
                </div>
            </div>
        </div>

        <!-- Shows Base Price Trend Chart -->
        <div class="col-md-8 mb-4">
            <div class="card-custom p-4">
                <div class="d-flex align-items-center mb-4">
                    <i class="fas fa-chart-line text-warning me-2 fs-5"></i>
                    <div>
                        <h5 class="fw-bold mb-0">Base Price per Show</h5>
                        <small class="text-muted">Ticket price trend across all scheduled shows</small>
                    </div>
                </div>
                <asp:Chart ID="Chart1" runat="server" DataSourceID="SqlChartShows" Width="780px" Height="300px">
                    <Series>
                        <asp:Series Name="Price" XValueMember="SHOW_ID" YValueMembers="BASE_PRICE"
                            ChartType="Line"
                            Color="#f59e0b"
                            BorderWidth="3"
                            MarkerStyle="Circle"
                            MarkerSize="6"
                            MarkerColor="#dc3545">
                        </asp:Series>
                    </Series>
                    <ChartAreas>
                        <asp:ChartArea Name="ChartArea1" BackColor="Transparent">
                            <AxisX Title="Show ID" LineColor="#e2e8f0" MajorGrid-LineColor="#f1f5f9" Interval="1" />
                            <AxisY Title="Price (Rs.)" LineColor="#e2e8f0" MajorGrid-LineColor="#f1f5f9" />
                        </asp:ChartArea>
                    </ChartAreas>
                    <Legends>
                        <asp:Legend Enabled="false" />
                    </Legends>
                </asp:Chart>
                <asp:SqlDataSource ID="SqlChartShows" runat="server"
                    ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                    ProviderName="System.Data.OracleClient"
                    SelectCommand='SELECT SHOW_ID, BASE_PRICE FROM "SHOW" ORDER BY SHOW_ID'>
                </asp:SqlDataSource>
            </div>
        </div>
        
        <!-- Form View Section -->
        <div class="col-md-4">
            <div class="card-custom p-4 bg-light">
                <h5 class="fw-bold mb-4">Schedule Show</h5>
                <asp:FormView ID="FormView1" runat="server" DataKeyNames="SHOW_ID" DataSourceID="SqlDataSource1" DefaultMode="Insert" CssClass="w-100" OnItemInserted="FormView1_ItemInserted">
                    <InsertItemTemplate>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Show ID</label>
                            <asp:TextBox ID="SHOW_IDTextBox" runat="server" Text='<%# Bind("SHOW_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Movie ID</label>
                            <asp:TextBox ID="MOVIE_IDTextBox" runat="server" Text='<%# Bind("MOVIE_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Hall ID</label>
                            <asp:TextBox ID="HALL_IDTextBox" runat="server" Text='<%# Bind("HALL_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Show Date</label>
                            <asp:TextBox ID="SHOW_DATETextBox" runat="server" Text='<%# Bind("SHOW_DATE") %>' CssClass="form-control" TextMode="Date" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Show Time (HH:MM)</label>
                            <asp:TextBox ID="SHOW_TIMETextBox" runat="server" Text='<%# Bind("SHOW_TIME") %>' CssClass="form-control" TextMode="Time" />
                        </div>
                        <div class="mb-4">
                            <label class="form-label small fw-bold text-muted">Price</label>
                            <div class="input-group">
                                <span class="input-group-text">$</span>
                                <asp:TextBox ID="BASE_PRICETextBox" runat="server" Text='<%# Bind("BASE_PRICE") %>' CssClass="form-control" />
                            </div>
                        </div>
                        <div class="d-grid mt-2">
                            <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Add Showtime" CssClass="btn btn-primary" />
                        </div>
                    </InsertItemTemplate>
                    <EditItemTemplate>
                         <div class="mb-2"><strong>Show ID:</strong> <asp:Label ID="SHOW_IDLabel1" runat="server" Text='<%# Eval("SHOW_ID") %>' /></div>
                         <div class="mb-2"><strong>Movie ID:</strong> <asp:TextBox ID="MOVIE_IDTextBox" runat="server" Text='<%# Bind("MOVIE_ID") %>' CssClass="form-control mb-1"/></div>
                         <div class="mb-2"><strong>Hall ID:</strong> <asp:TextBox ID="HALL_IDTextBox" runat="server" Text='<%# Bind("HALL_ID") %>' CssClass="form-control mb-1"/></div>
                         <div class="mb-2"><strong>Date:</strong> <asp:TextBox ID="SHOW_DATETextBox" runat="server" Text='<%# Bind("SHOW_DATE") %>' CssClass="form-control mb-1"/></div>
                         <div class="mb-2"><strong>Time:</strong> <asp:TextBox ID="SHOW_TIMETextBox" runat="server" Text='<%# Bind("SHOW_TIME") %>' CssClass="form-control mb-1"/></div>
                         <div class="mb-3"><strong>Price:</strong> <asp:TextBox ID="BASE_PRICETextBox" runat="server" Text='<%# Bind("BASE_PRICE") %>' CssClass="form-control mb-1"/></div>
                         <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Save Changes" CssClass="btn btn-success me-2" />
                         <asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary"/>
                    </EditItemTemplate>
                </asp:FormView>
            </div>
        </div>
    </div>
    
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;SHOW&quot; WHERE &quot;SHOW_ID&quot; = :SHOW_ID" InsertCommand="INSERT INTO &quot;SHOW&quot; (&quot;SHOW_ID&quot;, &quot;SHOW_DATE&quot;, &quot;SHOW_TIME&quot;, &quot;BASE_PRICE&quot;, &quot;HALL_ID&quot;, &quot;MOVIE_ID&quot;) VALUES (:SHOW_ID, :SHOW_DATE, :SHOW_TIME, :BASE_PRICE, :HALL_ID, :MOVIE_ID)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM &quot;SHOW&quot;" UpdateCommand="UPDATE &quot;SHOW&quot; SET &quot;SHOW_DATE&quot; = :SHOW_DATE, &quot;SHOW_TIME&quot; = :SHOW_TIME, &quot;BASE_PRICE&quot; = :BASE_PRICE, &quot;HALL_ID&quot; = :HALL_ID, &quot;MOVIE_ID&quot; = :MOVIE_ID WHERE &quot;SHOW_ID&quot; = :SHOW_ID">
        <DeleteParameters><asp:Parameter Name="SHOW_ID" Type="Decimal" /></DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="SHOW_ID" Type="Decimal" />
            <asp:Parameter Name="SHOW_DATE" Type="DateTime" />
            <asp:Parameter Name="SHOW_TIME" Type="String" />
            <asp:Parameter Name="BASE_PRICE" Type="Decimal" />
            <asp:Parameter Name="HALL_ID" Type="Decimal" />
            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="SHOW_DATE" Type="DateTime" />
            <asp:Parameter Name="SHOW_TIME" Type="String" />
            <asp:Parameter Name="BASE_PRICE" Type="Decimal" />
            <asp:Parameter Name="HALL_ID" Type="Decimal" />
            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
            <asp:Parameter Name="SHOW_ID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>

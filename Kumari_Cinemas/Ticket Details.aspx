<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Ticket Details.aspx.cs" Inherits="Kumari_Cinemas.Ticket_Details" %>
<%@ Register assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" namespace="System.Web.UI.DataVisualization.Charting" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">Manage Tickets</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="PageHeaderContent" runat="server">Ticket Management</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="AlertPanel" runat="server" Visible="false" CssClass="alert alert-dismissible fade show mb-4" role="alert">
        <asp:Literal ID="AlertMessage" runat="server"></asp:Literal>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </asp:Panel>
    <div class="row">
        <!-- Grid View section -->
        <div class="col-md-8">
            <div class="card-custom p-4 mb-4">
                <h5 class="fw-bold mb-4"><i class="fas fa-ticket-alt text-success me-2"></i> All Tickets</h5>
                <div class="table-responsive">
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table-custom text-nowrap" DataKeyNames="TICKET_ID" DataSourceID="SqlDataSource2" GridLines="None" AllowPaging="True" PageSize="5" OnRowDeleted="GridView1_RowDeleted" OnRowUpdated="GridView1_RowUpdated">
                        <Columns>
                            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ControlStyle-CssClass="btn btn-sm btn-outline-primary m-1" />
                            <asp:BoundField DataField="TICKET_ID" HeaderText="Ticket ID" ReadOnly="True" SortExpression="TICKET_ID" />
                            <asp:BoundField DataField="BOOKING_ID" HeaderText="Booking ID" SortExpression="BOOKING_ID" />
                            <asp:BoundField DataField="TICKET_PRICE" HeaderText="Price" SortExpression="TICKET_PRICE" DataFormatString="{0:C}" />
                            <asp:BoundField DataField="SEAT_NUMBER" HeaderText="Seat No." SortExpression="SEAT_NUMBER" />
                            <asp:BoundField DataField="SEAT_ID" HeaderText="Seat ID" SortExpression="SEAT_ID" />
                            <asp:BoundField DataField="SEAT_STATUS" HeaderText="Status" SortExpression="SEAT_STATUS" />
                        </Columns>
                        <PagerStyle CssClass="pagination justify-content-end bg-transparent" />
                    </asp:GridView>
                </div>
            </div>
            
            <div class="card-custom p-4 mt-4">
                <div class="d-flex align-items-center mb-4">
                    <i class="fas fa-chart-pie text-success me-2 fs-5"></i>
                    <div>
                        <h5 class="fw-bold mb-0">Ticket Price Distribution</h5>
                        <small class="text-muted">Breakdown of revenue by price points</small>
                    </div>
                </div>
                <asp:Chart ID="ChartTicketPrice" runat="server" DataSourceID="SqlChartTicketPrice" Width="780px" Height="280px">
                    <Series>
                        <asp:Series Name="Series1" XValueMember="TICKET_PRICE" YValueMembers="CNT"
                            ChartType="Doughnut" 
                            CustomProperties="PieDrawingStyle=Concave, DoughnutRadius=60"
                            IsValueShownAsLabel="true" LabelFormat="{0} tickets">
                        </asp:Series>
                    </Series>
                    <ChartAreas>
                        <asp:ChartArea Name="ChartArea1" BackColor="Transparent" />
                    </ChartAreas>
                    <Legends>
                        <asp:Legend Name="Legend1" Docking="Bottom" Alignment="Center" />
                    </Legends>
                </asp:Chart>
                <asp:SqlDataSource ID="SqlChartTicketPrice" runat="server"
                    ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                    ProviderName="System.Data.OracleClient"
                    SelectCommand='SELECT TICKET_PRICE, COUNT(TICKET_ID) AS CNT FROM TICKET GROUP BY TICKET_PRICE ORDER BY TICKET_PRICE'>
                </asp:SqlDataSource>
            </div>
        </div>
        
        <!-- Form View Section -->
        <div class="col-md-4">
            <div class="card-custom p-4 bg-light">
                <h5 class="fw-bold mb-4">Add / Edit Ticket</h5>
                <asp:FormView ID="FormView1" runat="server" DataKeyNames="TICKET_ID" DataSourceID="SqlDataSource2" DefaultMode="Insert" CssClass="w-100" OnItemInserted="FormView1_ItemInserted">
                    <InsertItemTemplate>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Ticket ID</label>
                            <asp:TextBox ID="TICKET_IDTextBox" runat="server" Text='<%# Bind("TICKET_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Booking ID</label>
                            <asp:TextBox ID="BOOKING_IDTextBox" runat="server" Text='<%# Bind("BOOKING_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Ticket Price</label>
                            <div class="input-group">
                                <span class="input-group-text">$</span>
                                <asp:TextBox ID="TICKET_PRICETextBox" runat="server" Text='<%# Bind("TICKET_PRICE") %>' CssClass="form-control" />
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Seat Number (e.g., A1)</label>
                            <asp:TextBox ID="SEAT_NUMBERTextBox" runat="server" Text='<%# Bind("SEAT_NUMBER") %>' CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Seat ID</label>
                            <asp:TextBox ID="SEAT_IDTextBox" runat="server" Text='<%# Bind("SEAT_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="mb-4">
                            <label class="form-label small fw-bold text-muted">Seat Status</label>
                            <asp:TextBox ID="SEAT_STATUSTextBox" runat="server" Text='<%# Bind("SEAT_STATUS") %>' CssClass="form-control" />
                        </div>
                        <div class="d-grid mt-2">
                            <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Add Ticket" CssClass="btn btn-primary" />
                        </div>
                    </InsertItemTemplate>
                    <EditItemTemplate>
                         <div class="mb-2"><strong>Ticket ID:</strong> <asp:Label ID="TICKET_IDLabel1" runat="server" Text='<%# Eval("TICKET_ID") %>' /></div>
                         <div class="mb-2"><strong>Booking ID:</strong> <asp:TextBox ID="BOOKING_IDTextBox" runat="server" Text='<%# Bind("BOOKING_ID") %>' CssClass="form-control mb-1"/></div>
                         <div class="mb-2"><strong>Ticket Price:</strong> <asp:TextBox ID="TICKET_PRICETextBox" runat="server" Text='<%# Bind("TICKET_PRICE") %>' CssClass="form-control mb-1"/></div>
                         <div class="mb-2"><strong>Seat Number:</strong> <asp:TextBox ID="SEAT_NUMBERTextBox" runat="server" Text='<%# Bind("SEAT_NUMBER") %>' CssClass="form-control mb-1"/></div>
                         <div class="mb-2"><strong>Seat ID:</strong> <asp:TextBox ID="SEAT_IDTextBox" runat="server" Text='<%# Bind("SEAT_ID") %>' CssClass="form-control mb-1"/></div>
                         <div class="mb-3"><strong>Seat Status:</strong> <asp:TextBox ID="SEAT_STATUSTextBox" runat="server" Text='<%# Bind("SEAT_STATUS") %>' CssClass="form-control mb-1"/></div>
                         <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Save Changes" CssClass="btn btn-success me-2" />
                         <asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary"/>
                    </EditItemTemplate>
                </asp:FormView>
            </div>
        </div>
    </div>
    
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;TICKET&quot; WHERE &quot;TICKET_ID&quot; = :TICKET_ID" InsertCommand="INSERT INTO &quot;TICKET&quot; (&quot;TICKET_ID&quot;, &quot;TICKET_PRICE&quot;, &quot;SEAT_ID&quot;, &quot;SEAT_STATUS&quot;, &quot;SEAT_NUMBER&quot;, &quot;BOOKING_ID&quot;) VALUES (:TICKET_ID, :TICKET_PRICE, :SEAT_ID, :SEAT_STATUS, :SEAT_NUMBER, :BOOKING_ID)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM &quot;TICKET&quot;" UpdateCommand="UPDATE &quot;TICKET&quot; SET &quot;TICKET_PRICE&quot; = :TICKET_PRICE, &quot;SEAT_ID&quot; = :SEAT_ID, &quot;SEAT_STATUS&quot; = :SEAT_STATUS, &quot;SEAT_NUMBER&quot; = :SEAT_NUMBER, &quot;BOOKING_ID&quot; = :BOOKING_ID WHERE &quot;TICKET_ID&quot; = :TICKET_ID">
        <DeleteParameters><asp:Parameter Name="TICKET_ID" Type="Decimal" /></DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="TICKET_ID" Type="Decimal" />
            <asp:Parameter Name="TICKET_PRICE" Type="Decimal" />
            <asp:Parameter Name="SEAT_ID" Type="Decimal" />
            <asp:Parameter Name="SEAT_STATUS" Type="String" />
            <asp:Parameter Name="SEAT_NUMBER" Type="String" />
            <asp:Parameter Name="BOOKING_ID" Type="Decimal" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="TICKET_PRICE" Type="Decimal" />
            <asp:Parameter Name="SEAT_ID" Type="Decimal" />
            <asp:Parameter Name="SEAT_STATUS" Type="String" />
            <asp:Parameter Name="SEAT_NUMBER" Type="String" />
            <asp:Parameter Name="BOOKING_ID" Type="Decimal" />
            <asp:Parameter Name="TICKET_ID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>

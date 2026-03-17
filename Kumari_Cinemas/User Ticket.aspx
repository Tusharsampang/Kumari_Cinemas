<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="User Ticket.aspx.cs" Inherits="Kumari_Cinemas.User_Ticket" %>
<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">User Ticket Report</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="PageHeaderContent" runat="server">
    <i class="fas fa-user-circle text-danger me-2"></i> User Ticket Report
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Filters Card -->
    <div class="card-custom p-4 mb-4 border border-light">
        <h6 class="fw-bold mb-3 text-danger"><i class="fas fa-search me-2"></i> Select User & Date Range</h6>
        
        <div class="row g-3 align-items-end">
            <div class="col-md-4">
                <label class="form-label small text-muted text-uppercase fw-bold">Select User</label>
                <asp:DropDownList ID="ddlUser" runat="server" CssClass="form-select" DataSourceID="SqlDataUsers" DataTextField="USERNAME" DataValueField="USER_ID">
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataUsers" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="System.Data.OracleClient" SelectCommand="SELECT USER_ID, USERNAME FROM USER_3"></asp:SqlDataSource>
            </div>
            
            <div class="col-md-3">
                <label class="form-label small text-muted text-uppercase fw-bold">From Date</label>
                <div class="input-group">
                    <asp:TextBox ID="txtFromDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    <span class="input-group-text bg-white"><i class="far fa-calendar-alt text-muted"></i></span>
                </div>
            </div>
            
            <div class="col-md-3">
                <label class="form-label small text-muted text-uppercase fw-bold">To Date (6-month period)</label>
                <div class="input-group">
                    <asp:TextBox ID="txtToDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    <span class="input-group-text bg-white"><i class="far fa-calendar-alt text-muted"></i></span>
                </div>
            </div>
            
            <div class="col-md-3 d-flex gap-2">
                <asp:Button ID="btnGenerate" runat="server" Text="Generate" CssClass="btn btn-danger flex-grow-1 fw-bold" />
                <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-outline-secondary px-4 flex-shrink-0" />
            </div>
        </div>
    </div>

    <!-- Customer Profile Data -->
    <div class="card-custom p-4 mb-4 border border-light">
        <h6 class="fw-bold mb-4 text-danger"><i class="far fa-id-card me-2"></i> Customer Profile Details</h6>
        
        <asp:FormView ID="fvUserProfile" runat="server" DataSourceID="SqlDataUserProfile" RenderOuterTable="false">
            <ItemTemplate>
                <div class="row text-center">
                    <div class="col-md-4 border-end">
                        <p class="text-uppercase small fw-bold text-muted mb-1">User ID</p>
                        <h4 class="fw-bold text-dark"><%# Eval("USER_ID") %></h4>
                    </div>
                    <div class="col-md-4 border-end">
                        <p class="text-uppercase small fw-bold text-muted mb-1">Username</p>
                        <h4 class="fw-bold text-danger"><%# Eval("USERNAME") %></h4>
                    </div>
                    <div class="col-md-4">
                        <p class="text-uppercase small fw-bold text-muted mb-1">Address</p>
                        <h4 class="fw-bold text-dark"><%# Eval("ADDRESS") %></h4>
                    </div>
                </div>
            </ItemTemplate>
        </asp:FormView>
        <asp:SqlDataSource ID="SqlDataUserProfile" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="System.Data.OracleClient" 
            SelectCommand="SELECT USER_ID, USERNAME, ADDRESS FROM USER_3 WHERE USER_ID = :USER_ID">
            <SelectParameters>
                <asp:ControlParameter ControlID="ddlUser" Name="USER_ID" PropertyName="SelectedValue" Type="Decimal" />
            </SelectParameters>
        </asp:SqlDataSource>
    </div>

    <!-- Ticket Chart -->
    <div class="card-custom p-4 mb-4 border border-light">
        <h6 class="fw-bold mb-4 text-danger"><i class="fas fa-chart-pie me-2"></i> Ticket Purchase Distribution</h6>
        <asp:Chart ID="ChartUserTickets" runat="server" DataSourceID="SqlDataTickets" Width="780px" Height="320px" Palette="None" PaletteCustomColors="#ef4444; #f59e0b; #10b981; #3b82f6; #8b5cf6; #06b6d4">
            <Series>
                <asp:Series Name="Series1" XValueMember="TITLE" YValueMembers="TICKET_ID"
                    ChartType="Doughnut" 
                    CustomProperties="DoughnutRadius=60, PieLabelStyle=Outside"
                    IsValueShownAsLabel="true" LabelFormat="{0}" Font="Arial, 9pt">
                </asp:Series>
            </Series>
            <ChartAreas>
                <asp:ChartArea Name="ChartArea1" BackColor="Transparent" />
            </ChartAreas>
            <Legends>
                <asp:Legend Name="Legend1" Docking="Bottom" Alignment="Center" Font="Arial, 10pt" BackColor="Transparent" />
            </Legends>
        </asp:Chart>
    </div>
    
    <!-- Booking History -->
    <div class="card-custom p-4 border border-light">
        <h6 class="fw-bold mb-4 text-danger"><i class="fas fa-history me-2"></i> Booking Transaction History</h6>
        
        <div class="table-responsive">
            <asp:GridView ID="gvTickets" runat="server" AutoGenerateColumns="False" CssClass="table-custom text-nowrap" DataSourceID="SqlDataTickets" GridLines="None" EmptyDataText="No tickets found for the selected user in this date range.">
                <Columns>
                    <asp:BoundField DataField="TICKET_ID" HeaderText="Ticket ID" />
                    <asp:BoundField DataField="TITLE" HeaderText="Movie Title" />
                    <asp:BoundField DataField="THEATRE_NAME" HeaderText="Theater" />
                    <asp:BoundField DataField="THEATRE_CITY" HeaderText="City" />
                    <asp:TemplateField HeaderText="Hall">
                        <ItemTemplate>Hall #<%# Eval("HALL_TYPE") %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="SHOW_DATE" HeaderText="Show Date" DataFormatString="{0:MMM d, yyyy}" />
                    <asp:BoundField DataField="SHOW_TIME" HeaderText="Time" />
                    <asp:BoundField DataField="TICKET_PRICE" HeaderText="Price" DataFormatString="Rs. {0:N2}" ItemStyle-Font-Bold="true" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class="badge bg-success bg-opacity-25 text-success px-3 py-2 rounded-pill d-inline-block">Paid</span>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
        
        <div class="d-flex justify-content-between align-items-center mt-4 pt-3 border-top">
            <asp:FormView ID="fvSummary" runat="server" DataSourceID="SqlDataSummary" RenderOuterTable="false">
                <ItemTemplate>
                    <div class="text-muted fw-bold">Total Tickets: <span class="text-dark"><%# Eval("T_TICKETS") %></span></div>
                    <div class="h5 fw-bold m-0 text-danger">Total Spent: Rs. <%# Eval("T_PRICE", "{0:N2}") %></div>
                </ItemTemplate>
            </asp:FormView>
        </div>
        
        <asp:SqlDataSource ID="SqlDataTickets" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="System.Data.OracleClient" 
            SelectCommand="SELECT tk.TICKET_ID, m.TITLE, t.THEATRE_NAME, t.THEATRE_CITY, h.HALL_TYPE, s.SHOW_DATE, s.SHOW_TIME, tk.TICKET_PRICE FROM BOOKING b JOIN TICKET tk ON b.BOOKING_ID = tk.BOOKING_ID JOIN PAYMENT p ON tk.TICKET_ID = p.TICKET_ID JOIN SHOW s ON b.SHOW_ID = s.SHOW_ID JOIN MOVIE m ON s.MOVIE_ID = m.MOVIE_ID JOIN HALL h ON s.HALL_ID = h.HALL_ID JOIN THEATER t ON h.THEATER_ID = t.THEATRE_ID WHERE b.USER_ID = :USER_ID AND b.BOOKING_TIMESTAMP &gt;= :FROM_DATE AND b.BOOKING_TIMESTAMP &lt;= :TO_DATE AND b.BOOKING_STATUS = 'Confirmed' ORDER BY s.SHOW_DATE DESC">
            <SelectParameters>
                <asp:ControlParameter ControlID="ddlUser" Name="USER_ID" PropertyName="SelectedValue" Type="Decimal" />
                <asp:ControlParameter ControlID="txtFromDate" Name="FROM_DATE" PropertyName="Text" Type="DateTime" />
                <asp:ControlParameter ControlID="txtToDate" Name="TO_DATE" PropertyName="Text" Type="DateTime" />
            </SelectParameters>
        </asp:SqlDataSource>
        
        <asp:SqlDataSource ID="SqlDataSummary" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="System.Data.OracleClient" 
            SelectCommand="SELECT COUNT(tk.TICKET_ID) as T_TICKETS, COALESCE(SUM(tk.TICKET_PRICE), 0) as T_PRICE FROM BOOKING b JOIN TICKET tk ON b.BOOKING_ID = tk.BOOKING_ID JOIN PAYMENT p ON tk.TICKET_ID = p.TICKET_ID WHERE b.USER_ID = :USER_ID AND b.BOOKING_TIMESTAMP &gt;= :FROM_DATE AND b.BOOKING_TIMESTAMP &lt;= :TO_DATE AND b.BOOKING_STATUS = 'Confirmed'">
            <SelectParameters>
                <asp:ControlParameter ControlID="ddlUser" Name="USER_ID" PropertyName="SelectedValue" Type="Decimal" />
                <asp:ControlParameter ControlID="txtFromDate" Name="FROM_DATE" PropertyName="Text" Type="DateTime" />
                <asp:ControlParameter ControlID="txtToDate" Name="TO_DATE" PropertyName="Text" Type="DateTime" />
            </SelectParameters>
        </asp:SqlDataSource>
    </div>
</asp:Content>

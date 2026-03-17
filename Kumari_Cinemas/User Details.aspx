<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="User Details.aspx.cs" Inherits="Kumari_Cinemas.User_Details" %>
<%@ Register assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" namespace="System.Web.UI.DataVisualization.Charting" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">Manage Users</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="PageHeaderContent" runat="server">User Management</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="AlertPanel" runat="server" Visible="false" CssClass="alert alert-dismissible fade show mb-4" role="alert">
        <asp:Literal ID="AlertMessage" runat="server"></asp:Literal>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </asp:Panel>
    <!-- Data Section -->
    <div class="row">
        <div class="col-md-8">
            <div class="card-custom p-4 mb-4">
                <h5 class="fw-bold mb-4">User Directory</h5>
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table-custom" DataKeyNames="USER_ID" DataSourceID="SqlDataSource1" GridLines="None" AllowPaging="True" PageSize="5" OnRowDeleted="GridView1_RowDeleted" OnRowUpdated="GridView1_RowUpdated">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ControlStyle-CssClass="btn btn-sm btn-outline-primary shadow-sm" />
                        <asp:BoundField DataField="USER_ID" HeaderText="ID" ReadOnly="True" SortExpression="USER_ID" />
                        <asp:BoundField DataField="USERNAME" HeaderText="Username" SortExpression="USERNAME" />
                        <asp:BoundField DataField="ADDRESS" HeaderText="Address" SortExpression="ADDRESS" />
                        <asp:BoundField DataField="EMAIL" HeaderText="Email" SortExpression="EMAIL" />
                        <asp:BoundField DataField="PHONENUMBER" HeaderText="Phone" SortExpression="PHONENUMBER" />
                    </Columns>
                    <PagerStyle CssClass="pagination justify-content-end bg-transparent" />
                </asp:GridView>
            </div>
        </div>
        
        <div class="col-md-4">
            <div class="card-custom p-4 mb-4 bg-light">
                <h5 class="fw-bold mb-4">Manage User</h5>
                <asp:FormView ID="FormView1" runat="server" DataKeyNames="USER_ID" DataSourceID="SqlDataSource1" DefaultMode="Insert" CssClass="w-100" OnItemInserted="FormView1_ItemInserted">
                    <InsertItemTemplate>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">ID</label>
                            <asp:TextBox ID="USER_IDTextBox" runat="server" Text='<%# Bind("USER_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Username</label>
                            <asp:TextBox ID="USERNAMETextBox" runat="server" Text='<%# Bind("USERNAME") %>' CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Address</label>
                            <asp:TextBox ID="ADDRESSTextBox" runat="server" Text='<%# Bind("ADDRESS") %>' CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Email</label>
                            <asp:TextBox ID="EMAILTextBox" runat="server" Text='<%# Bind("EMAIL") %>' CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Phone Number</label>
                            <asp:TextBox ID="PHONENUMBERTextBox" runat="server" Text='<%# Bind("PHONENUMBER") %>' CssClass="form-control" />
                        </div>
                        <div class="d-grid gap-2">
                            <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Add New User" CssClass="btn btn-primary" />
                        </div>
                    </InsertItemTemplate>
                </asp:FormView>
            </div>
        </div>
    </div>

    <!-- Users by City Bar Chart -->
    <div class="row mt-4">
        <div class="col-12">
            <div class="card-custom p-4">
                <div class="d-flex align-items-center mb-4">
                    <i class="fas fa-map-marker-alt text-primary me-2 fs-5"></i>
                    <div>
                        <h5 class="fw-bold mb-0">Users Distribution by City</h5>
                        <small class="text-muted">Proportion of users per location</small>
                    </div>
                </div>
                <asp:Chart ID="ChartUserCity" runat="server" DataSourceID="SqlChartUserCity" Width="900px" Height="450px" Palette="None" PaletteCustomColors="#3b82f6; #10b981; #f59e0b; #ef4444; #8b5cf6">
                    <Series>
                        <asp:Series Name="Series1" XValueMember="ADDRESS" YValueMembers="CNT"
                            ChartType="Bar" BorderColor="Transparent" IsValueShownAsLabel="true"
                            CustomProperties="BarLabelStyle=Outside, DrawingStyle=Cylinder">
                        </asp:Series>
                    </Series>
                    <ChartAreas>
                        <asp:ChartArea Name="ChartArea1" BackColor="Transparent">
                            <AxisX LineColor="#e2e8f0" MajorGrid-LineColor="Transparent" Interval="1">
                                <LabelStyle Font="Arial, 10pt" />
                            </AxisX>
                            <AxisY LineColor="#e2e8f0" MajorGrid-LineColor="#f1f5f9">
                                <LabelStyle Font="Arial, 9pt" />
                            </AxisY>
                        </asp:ChartArea>
                    </ChartAreas>
                </asp:Chart>
                <asp:SqlDataSource ID="SqlChartUserCity" runat="server"
                    ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                    ProviderName="System.Data.OracleClient"
                    SelectCommand='SELECT ADDRESS, COUNT(USER_ID) AS CNT FROM "USER_3" GROUP BY ADDRESS ORDER BY CNT DESC'>
                </asp:SqlDataSource>
            </div>
        </div>
    </div>
    
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;USER_3&quot; WHERE &quot;USER_ID&quot; = :USER_ID" InsertCommand="INSERT INTO &quot;USER_3&quot; (&quot;USER_ID&quot;, &quot;USERNAME&quot;, &quot;ADDRESS&quot;, &quot;EMAIL&quot;, &quot;PHONENUMBER&quot;) VALUES (:USER_ID, :USERNAME, :ADDRESS, :EMAIL, :PHONENUMBER)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM &quot;USER_3&quot;" UpdateCommand="UPDATE &quot;USER_3&quot; SET &quot;USERNAME&quot; = :USERNAME, &quot;ADDRESS&quot; = :ADDRESS, &quot;EMAIL&quot; = :EMAIL, &quot;PHONENUMBER&quot; = :PHONENUMBER WHERE &quot;USER_ID&quot; = :USER_ID">
        <DeleteParameters>
            <asp:Parameter Name="USER_ID" Type="Decimal" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="USER_ID" Type="Decimal" />
            <asp:Parameter Name="USERNAME" Type="String" />
            <asp:Parameter Name="ADDRESS" Type="String" />
            <asp:Parameter Name="EMAIL" Type="String" />
            <asp:Parameter Name="PHONENUMBER" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="USERNAME" Type="String" />
            <asp:Parameter Name="ADDRESS" Type="String" />
            <asp:Parameter Name="EMAIL" Type="String" />
            <asp:Parameter Name="PHONENUMBER" Type="String" />
            <asp:Parameter Name="USER_ID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>

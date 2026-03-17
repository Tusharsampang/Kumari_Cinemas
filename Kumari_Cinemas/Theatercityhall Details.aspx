<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Theatercityhall Details.aspx.cs" Inherits="Kumari_Cinemas.Theatercityhall_Details1" %>
<%@ Register assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" namespace="System.Web.UI.DataVisualization.Charting" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">Manage Theaters</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="PageHeaderContent" runat="server">Theaters & Halls Management</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="AlertPanel" runat="server" Visible="false" CssClass="alert alert-dismissible fade show mb-4" role="alert">
        <asp:Literal ID="AlertMessage" runat="server"></asp:Literal>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </asp:Panel>
    <div class="row">
        <!-- Grid View section -->
        <div class="col-md-7">
            <div class="card-custom p-4 mb-4">
                <h5 class="fw-bold mb-4"><i class="fas fa-building text-info me-2"></i> Theater Directory</h5>
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table-custom" DataKeyNames="THEATRE_ID" DataSourceID="SqlDataSource1" GridLines="None" AllowPaging="True" PageSize="5" OnRowDeleted="GridView1_RowDeleted" OnRowUpdated="GridView1_RowUpdated">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ControlStyle-CssClass="btn btn-sm btn-outline-primary m-1" />
                        <asp:BoundField DataField="THEATRE_ID" HeaderText="ID" ReadOnly="True" SortExpression="THEATRE_ID" />
                        <asp:BoundField DataField="THEATRE_NAME" HeaderText="Theater Name" SortExpression="THEATRE_NAME" />
                        <asp:BoundField DataField="THEATRE_CITY" HeaderText="City" SortExpression="THEATRE_CITY" />
                        <asp:BoundField DataField="THEATRE_LOCATION" HeaderText="Location" SortExpression="THEATRE_LOCATION" />
                    </Columns>
                    <PagerStyle CssClass="pagination justify-content-end bg-transparent" />
                </asp:GridView>
            </div>
        </div>
        
        <!-- Theaters per City Pie Chart -->
        <div class="col-md-7 mb-4">
            <div class="card-custom p-4">
                <div class="d-flex align-items-center mb-4">
                    <i class="fas fa-chart-pie text-info me-2 fs-5"></i>
                    <div>
                        <h5 class="fw-bold mb-0">Theaters Distribution per City</h5>
                        <small class="text-muted">Count of theaters in each registered city</small>
                    </div>
                </div>
                <asp:Chart ID="ChartTheaterCity" runat="server" DataSourceID="SqlChartTheaterCity" Width="700px" Height="320px" Palette="None" PaletteCustomColors="#06b6d4; #3b82f6; #8b5cf6; #ec4899; #ef4444">
                    <Series>
                        <asp:Series Name="Series1" XValueMember="THEATRE_CITY" YValueMembers="CNT"
                            ChartType="Doughnut"
                            CustomProperties="DoughnutRadius=60, PieLabelStyle=Outside"
                            IsValueShownAsLabel="true" Font="Arial, 9pt">
                        </asp:Series>
                    </Series>
                    <ChartAreas>
                        <asp:ChartArea Name="ChartArea1" BackColor="Transparent" />
                    </ChartAreas>
                    <Legends>
                        <asp:Legend Name="Legend1" Docking="Bottom" Alignment="Center" Font="Arial, 10pt" BackColor="Transparent" />
                    </Legends>
                </asp:Chart>
                <asp:SqlDataSource ID="SqlChartTheaterCity" runat="server"
                    ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                    ProviderName="System.Data.OracleClient"
                    SelectCommand='SELECT THEATRE_CITY, COUNT(THEATRE_ID) AS CNT FROM "THEATER" GROUP BY THEATRE_CITY ORDER BY CNT DESC'>
                </asp:SqlDataSource>
            </div>
        </div>
        
        <!-- Form View Section -->
        <div class="col-md-5">
            <div class="card-custom p-4 bg-light">
                <h5 class="fw-bold mb-4">Add / Edit Theater</h5>
                <asp:FormView ID="FormView1" runat="server" DataKeyNames="THEATRE_ID" DataSourceID="SqlDataSource1" DefaultMode="Insert" CssClass="w-100" OnItemInserted="FormView1_ItemInserted">
                    <InsertItemTemplate>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Theater ID</label>
                            <asp:TextBox ID="THEATRE_IDTextBox" runat="server" Text='<%# Bind("THEATRE_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Theater Name</label>
                            <asp:TextBox ID="THEATRE_NAMETextBox" runat="server" Text='<%# Bind("THEATRE_NAME") %>' CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">City</label>
                            <asp:TextBox ID="THEATRE_CITYTextBox" runat="server" Text='<%# Bind("THEATRE_CITY") %>' CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Location</label>
                            <asp:TextBox ID="THEATRE_LOCATIONTextBox" runat="server" Text='<%# Bind("THEATRE_LOCATION") %>' CssClass="form-control" />
                        </div>
                        <div class="d-grid mt-4">
                            <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Add Theater" CssClass="btn btn-primary" />
                        </div>
                    </InsertItemTemplate>
                    <EditItemTemplate>
                        <!-- Keep existing Edit template design as fallback if they click edit, adapting styles -->
                         <div class="mb-2"><strong>ID:</strong> <asp:Label ID="THEATRE_IDLabel1" runat="server" Text='<%# Eval("THEATRE_ID") %>' /></div>
                         <div class="mb-2"><strong>Name:</strong> <asp:TextBox ID="THEATRE_NAMETextBox" runat="server" Text='<%# Bind("THEATRE_NAME") %>' CssClass="form-control mb-1"/></div>
                         <div class="mb-2"><strong>City:</strong> <asp:TextBox ID="THEATRE_CITYTextBox" runat="server" Text='<%# Bind("THEATRE_CITY") %>' CssClass="form-control mb-1"/></div>
                         <div class="mb-3"><strong>Location:</strong> <asp:TextBox ID="THEATRE_LOCATIONTextBox" runat="server" Text='<%# Bind("THEATRE_LOCATION") %>' CssClass="form-control mb-1"/></div>
                         <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Update" CssClass="btn btn-success me-2" />
                         <asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary"/>
                    </EditItemTemplate>
                </asp:FormView>
            </div>
        </div>
    </div>
    
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;THEATER&quot; WHERE &quot;THEATRE_ID&quot; = :THEATRE_ID" InsertCommand="INSERT INTO &quot;THEATER&quot; (&quot;THEATRE_ID&quot;, &quot;THEATRE_NAME&quot;, &quot;THEATRE_CITY&quot;, &quot;THEATRE_LOCATION&quot;) VALUES (:THEATRE_ID, :THEATRE_NAME, :THEATRE_CITY, :THEATRE_LOCATION)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM &quot;THEATER&quot;" UpdateCommand="UPDATE &quot;THEATER&quot; SET &quot;THEATRE_NAME&quot; = :THEATRE_NAME, &quot;THEATRE_CITY&quot; = :THEATRE_CITY, &quot;THEATRE_LOCATION&quot; = :THEATRE_LOCATION WHERE &quot;THEATRE_ID&quot; = :THEATRE_ID">
        <DeleteParameters><asp:Parameter Name="THEATRE_ID" Type="Decimal" /></DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="THEATRE_ID" Type="Decimal" />
            <asp:Parameter Name="THEATRE_NAME" Type="String" />
            <asp:Parameter Name="THEATRE_CITY" Type="String" />
            <asp:Parameter Name="THEATRE_LOCATION" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="THEATRE_NAME" Type="String" />
            <asp:Parameter Name="THEATRE_CITY" Type="String" />
            <asp:Parameter Name="THEATRE_LOCATION" Type="String" />
            <asp:Parameter Name="THEATRE_ID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>

<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Movie Details.aspx.cs" Inherits="Kumari_Cinemas.Movie_Details" %>
<%@ Register assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" namespace="System.Web.UI.DataVisualization.Charting" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">Manage Movies</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="PageHeaderContent" runat="server">Movie Inventory</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="AlertPanel" runat="server" Visible="false" CssClass="alert alert-dismissible fade show mb-4" role="alert">
        <asp:Literal ID="AlertMessage" runat="server"></asp:Literal>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </asp:Panel>
    
    <div class="row">
        <div class="col-lg-8 mb-4">
            <div class="card-custom p-4">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h5 class="fw-bold m-0"><i class="fas fa-film text-success me-2"></i> Current Movies</h5>
                </div>
                
                <div class="table-responsive">
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table-custom text-nowrap" DataKeyNames="MOVIE_ID" DataSourceID="SqlDataSource1" GridLines="None" AllowPaging="True" PageSize="5" OnRowDeleted="GridView1_RowDeleted" OnRowUpdated="GridView1_RowUpdated">
                        <Columns>
                            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ControlStyle-CssClass="btn btn-sm btn-outline-primary shadow-sm" />
                            <asp:BoundField DataField="MOVIE_ID" HeaderText="ID" ReadOnly="True" SortExpression="MOVIE_ID" />
                            <asp:BoundField DataField="TITLE" HeaderText="Title" SortExpression="TITLE" />
                            <asp:BoundField DataField="DURATION" HeaderText="Duration (m)" SortExpression="DURATION" />
                            <asp:BoundField DataField="LANGUAGE" HeaderText="Language" SortExpression="LANGUAGE" />
                            <asp:BoundField DataField="GENRE" HeaderText="Genre" SortExpression="GENRE" />
                            <asp:BoundField DataField="RELEASE_DATE" HeaderText="Release Date" SortExpression="RELEASE_DATE" DataFormatString="{0:MMM dd, yyyy}" />
                        </Columns>
                        <PagerStyle CssClass="pagination justify-content-end bg-transparent" />
                    </asp:GridView>
                </div>
            </div>
        </div>

        </div>

        <!-- Movies by Genre Pie Chart -->
        <div class="col-lg-8 mb-4">
            <div class="card-custom p-4">
                <div class="d-flex align-items-center mb-4">
                    <i class="fas fa-chart-pie text-success me-2 fs-5"></i>
                    <div>
                        <h5 class="fw-bold mb-0">Movie Catalog by Genre</h5>
                        <small class="text-muted">Distribution of movies across genres</small>
                    </div>
                </div>
                <asp:Chart ID="Chart1" runat="server" DataSourceID="SqlChartMovies" Width="780px" Height="320px" Palette="None" PaletteCustomColors="#3b82f6; #10b981; #f59e0b; #ef4444; #8b5cf6">
                    <Series>
                        <asp:Series Name="Series1" XValueMember="GENRE" YValueMembers="CNT"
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
                <asp:SqlDataSource ID="SqlChartMovies" runat="server"
                    ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                    ProviderName="System.Data.OracleClient"
                    SelectCommand='SELECT GENRE, COUNT(MOVIE_ID) AS CNT FROM "MOVIE" GROUP BY GENRE ORDER BY CNT DESC'>
                </asp:SqlDataSource>
            </div>
        </div>


        <div class="col-lg-4 mb-4">
            <div class="card-custom p-4 bg-light">
                <h5 class="fw-bold mb-4">Manage Movie</h5>
                <asp:FormView ID="FormView1" runat="server" DataKeyNames="MOVIE_ID" DataSourceID="SqlDataSource1" DefaultMode="Insert" CssClass="w-100" OnItemInserted="FormView1_ItemInserted">
                    <InsertItemTemplate>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Movie ID</label>
                            <asp:TextBox ID="MOVIE_IDTextBox" runat="server" Text='<%# Bind("MOVIE_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Title</label>
                            <asp:TextBox ID="TITLETextBox" runat="server" Text='<%# Bind("TITLE") %>' CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Duration (mins)</label>
                            <asp:TextBox ID="DURATIONTextBox" runat="server" Text='<%# Bind("DURATION") %>' CssClass="form-control" TextMode="Number" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Language</label>
                            <asp:TextBox ID="LANGUAGETextBox" runat="server" Text='<%# Bind("LANGUAGE") %>' CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Genre</label>
                            <asp:TextBox ID="GENRETextBox" runat="server" Text='<%# Bind("GENRE") %>' CssClass="form-control" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Release Date</label>
                            <asp:TextBox ID="RELEASE_DATETextBox" runat="server" Text='<%# Bind("RELEASE_DATE") %>' CssClass="form-control" TextMode="Date" />
                        </div>
                        <div class="d-grid gap-2">
                            <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Add New Movie" CssClass="btn btn-success focus-ring" />
                        </div>
                    </InsertItemTemplate>
                </asp:FormView>
            </div>
        </div>
    </div>
        
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;MOVIE&quot; WHERE &quot;MOVIE_ID&quot; = :MOVIE_ID" InsertCommand="INSERT INTO &quot;MOVIE&quot; (&quot;MOVIE_ID&quot;, &quot;TITLE&quot;, &quot;DURATION&quot;, &quot;LANGUAGE&quot;, &quot;GENRE&quot;, &quot;RELEASE_DATE&quot;) VALUES (:MOVIE_ID, :TITLE, :DURATION, :LANGUAGE, :GENRE, :RELEASE_DATE)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM &quot;MOVIE&quot;" UpdateCommand="UPDATE &quot;MOVIE&quot; SET &quot;TITLE&quot; = :TITLE, &quot;DURATION&quot; = :DURATION, &quot;LANGUAGE&quot; = :LANGUAGE, &quot;GENRE&quot; = :GENRE, &quot;RELEASE_DATE&quot; = :RELEASE_DATE WHERE &quot;MOVIE_ID&quot; = :MOVIE_ID">
        <DeleteParameters>
            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
            <asp:Parameter Name="TITLE" Type="String" />
            <asp:Parameter Name="DURATION" Type="Decimal" />
            <asp:Parameter Name="LANGUAGE" Type="String" />
            <asp:Parameter Name="GENRE" Type="String" />
            <asp:Parameter Name="RELEASE_DATE" Type="DateTime" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="TITLE" Type="String" />
            <asp:Parameter Name="DURATION" Type="Decimal" />
            <asp:Parameter Name="LANGUAGE" Type="String" />
            <asp:Parameter Name="GENRE" Type="String" />
            <asp:Parameter Name="RELEASE_DATE" Type="DateTime" />
            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>

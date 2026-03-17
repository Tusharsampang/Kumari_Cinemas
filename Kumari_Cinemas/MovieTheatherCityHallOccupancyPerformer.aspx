<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="MovieTheatherCityHallOccupancyPerformer.aspx.cs" Inherits="Kumari_Cinemas.MovieTheatherCityHallOccupancyPerformer" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">Occupancy Performer</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="PageHeaderContent" runat="server">
    <i class="fas fa-chart-line text-danger me-2"></i> Occupancy Performer
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    
    <!-- Filters Card -->
    <div class="card-custom p-4 mb-4 border border-light">
        <h6 class="fw-bold mb-3 text-danger"><i class="fas fa-film me-2"></i> Select Movie</h6>
        
        <div class="row g-3 align-items-end">
            <div class="col-md-6">
                <label class="form-label small text-muted text-uppercase fw-bold">Movie Title</label>
                <asp:DropDownList ID="ddlMovie" runat="server" CssClass="form-select" DataSourceID="SqlDataMovies" DataTextField="TITLE" DataValueField="MOVIE_ID">
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataMovies" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="System.Data.OracleClient" SelectCommand="SELECT MOVIE_ID, TITLE FROM MOVIE ORDER BY TITLE"></asp:SqlDataSource>
            </div>
            
            <div class="col-md-3">
                <asp:Button ID="btnGenerate" runat="server" Text="Show Top 3 Theaters" CssClass="btn btn-danger w-100 fw-bold" />
            </div>
        </div>
    </div>

    <div class="row">
        <!-- Top Performing Theater Halls Grid -->
        <div class="col-md-8">
            <div class="card-custom p-4 mb-4 border border-light">
                <h6 class="fw-bold mb-4 text-danger"><i class="fas fa-trophy me-2"></i> Top Performing Theater Halls</h6>
                
                <div class="table-responsive">
                    <asp:GridView ID="gvOccupancy" runat="server" AutoGenerateColumns="False" CssClass="table-custom text-nowrap" DataSourceID="SqlDataOccupancy" GridLines="None" EmptyDataText="No occupancy data found for this movie.">
                        <Columns>
                            <asp:TemplateField HeaderText="Rank">
                                <ItemTemplate>
                                    <div class="bg-dark text-white rounded-circle d-flex align-items-center justify-content-center fw-bold" style="width: 28px; height: 28px;">
                                        <%# Container.DataItemIndex + 1 %>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="THEATRE_NAME" HeaderText="Theater" />
                            <asp:BoundField DataField="THEATRE_CITY" HeaderText="City" />
                            <asp:TemplateField HeaderText="Hall">
                                <ItemTemplate>Hall #<%# Eval("HALL_TYPE") %></ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Occupancy">
                                <ItemTemplate>
                                    <div class="d-flex align-items-center">
                                        <div class="progress me-2 rounded-pill bg-light" style="width: 80px; height: 6px;">
                                            <div class="progress-bar bg-danger rounded-pill" role="progressbar" style='width: <%# Eval("OCCUPANCY_PERCENT") %>%' aria-valuenow='<%# Eval("OCCUPANCY_PERCENT") %>' aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>
                                        <span class="fw-bold text-dark small"><%# Eval("OCCUPANCY_PERCENT") %>%</span>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
                
                <asp:SqlDataSource ID="SqlDataOccupancy" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="System.Data.OracleClient" 
                    SelectCommand="SELECT * FROM ( SELECT t.THEATRE_NAME, t.THEATRE_CITY, h.HALL_TYPE, ROUND((COUNT(p.TICKET_ID) / NULLIF(COUNT(DISTINCT s.SHOW_ID) * h.HALL_CAPACITY, 0)) * 100, 2) AS OCCUPANCY_PERCENT FROM SHOW s JOIN HALL h ON s.HALL_ID = h.HALL_ID JOIN THEATER t ON h.THEATER_ID = t.THEATRE_ID LEFT JOIN ( SELECT b.SHOW_ID, tk.TICKET_ID FROM BOOKING b JOIN TICKET tk ON b.BOOKING_ID = tk.BOOKING_ID JOIN PAYMENT pay ON tk.TICKET_ID = pay.TICKET_ID WHERE b.BOOKING_STATUS = 'Confirmed' ) p ON s.SHOW_ID = p.SHOW_ID WHERE s.MOVIE_ID = :MOVIE_ID GROUP BY t.THEATRE_NAME, t.THEATRE_CITY, h.HALL_TYPE, h.HALL_CAPACITY ORDER BY OCCUPANCY_PERCENT DESC ) WHERE ROWNUM &lt;= 3">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="ddlMovie" Name="MOVIE_ID" PropertyName="SelectedValue" Type="Decimal" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </div>
        </div>
        
        <!-- Movie Information Details -->
        <div class="col-md-4">
            <div class="card-custom p-4 border border-light">
                <h6 class="fw-bold mb-4 text-danger"><i class="fas fa-info-circle me-2"></i> Movie Details</h6>
                
                <asp:FormView ID="fvMovieInfo" runat="server" DataSourceID="SqlDataMovieInfo" RenderOuterTable="false">
                    <ItemTemplate>
                        <div class="mb-4">
                            <p class="text-uppercase small fw-bold text-muted mb-1">Title</p>
                            <h5 class="fw-bold text-danger"><%# Eval("TITLE") %></h5>
                        </div>
                        <div class="mb-4">
                            <p class="text-uppercase small fw-bold text-muted mb-1">Genre / Language</p>
                            <h6 class="fw-bold text-dark"><%# Eval("GENRE") %> &bull; <%# Eval("LANGUAGE") %></h6>
                        </div>
                        <div>
                            <p class="text-uppercase small fw-bold text-muted mb-1">Release Date</p>
                            <h6 class="fw-bold text-dark"><%# Eval("RELEASE_DATE", "{0:MMM d, yyyy}") %></h6>
                        </div>
                    </ItemTemplate>
                </asp:FormView>
                
                <asp:SqlDataSource ID="SqlDataMovieInfo" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="System.Data.OracleClient" 
                    SelectCommand="SELECT TITLE, GENRE, LANGUAGE, RELEASE_DATE FROM MOVIE WHERE MOVIE_ID = :MOVIE_ID">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="ddlMovie" Name="MOVIE_ID" PropertyName="SelectedValue" Type="Decimal" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </div>
        </div>
    </div>
</asp:Content>

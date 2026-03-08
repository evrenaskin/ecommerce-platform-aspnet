<%@ Page Title="" Language="C#" MasterPageFile="~/AdminLayout.Master" AutoEventWireup="true"
    CodeBehind="AdminAddProducts.aspx.cs" Inherits="Sahidencom.AdminAddProducts" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <form id="form1" runat="server">
            <asp:DataList ID="DataList1" runat="server" RepeatLayout="Flow">
                <ItemTemplate>
                    <div class="container mt-3">
                        <div class="card mb-3"
                            style="border: 1px solid #ddd; border-radius: 8px; box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);">
                            <div class="card-header bg-light" style="font-weight: bold;">
                                Product Information
                            </div>
                            <div class="card-body" style="font-size: 14px;">
                                <!-- User ID -->
                                <div class="mb-2">
                                    <label for="tboxUserID" class="form-label">UserID:</label>
                                    <input type="text" class="form-control form-control-sm" id="tboxUserID"
                                        runat="server" Value='<%# Eval("UserID") %>' readonly />
                                </div>

                                <!-- Product Category -->
                                <div class="mb-2">
                                    <label for="tboxCategory" class="form-label">Product Category:</label>
                                    <input type="text" class="form-control form-control-sm" id="tboxCategory"
                                        runat="server" Value='<%# Eval("CategoryName") %>' readonly />
                                </div>

                                <!-- Product Title -->
                                <div class="mb-2">
                                    <label for="tboxTitle" class="form-label">Ad Title:</label>
                                    <input type="text" class="form-control form-control-sm" id="tboxTitle"
                                        runat="server" Value='<%# Eval("ProductTitle") %>' readonly />
                                </div>

                                <!-- Product Photo -->
                                <div class="mb-2">
                                    <label for="tboxPhoto" class="form-label">Photo:</label>
                                    <br />
                                    <asp:Image ID="imgProduct" runat="server"
                                        ImageUrl='<%# Eval("ProductPhoto", "~/{0}") %>' AlternateText="Product Photo"
                                        CssClass="img-fluid"
                                        style="max-width: 150px; border: 1px solid #ddd; border-radius: 4px;" />
                                </div>

                                <!-- Product Description -->
                                <div class="mb-2">
                                    <label for="tboxDescription" class="form-label">Product Description:</label>
                                    <textarea class="form-control form-control-sm" id="tboxDescription" runat="server"
                                        rows="3" readonly><%# Eval("ProductDescription") %></textarea>
                                </div>

                                <!-- Product Price -->
                                <div class="mb-2">
                                    <label for="tboxPrice" class="form-label">Product Price:</label>
                                    <input type="text" class="form-control form-control-sm" id="tboxPrice"
                                        runat="server" Value='<%# Eval("ProductPrice") %>' readonly />
                                </div>

                                <!-- Approve and Delete Buttons -->
                                <div class="text-center mt-2">
                                    <a href='DeleteProducts.aspx?productid=<%# Eval("ProductID") %>'
                                        class="btn btn-danger">Delete</a>
                                    <a href='ApproveProducts.aspx?productid=<%# Eval("ProductID") %>'
                                        class="btn btn-success">Approve</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:DataList>
        </form>
    </asp:Content>
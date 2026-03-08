<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="AddProducts.aspx.cs"
    Inherits="Sahidencom.AddProducts" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

        <form id="form1" runat="server">
            <div class="container mt-4">
                <div class="card shadow-sm">
                    <div class="card-header">
                        <h4 class="mb-0">Product Information</h4>
                    </div>
                    <div class="card-body">
                        <div class="mb-3">
                            <label for="combobox" class="form-label">Product Category:</label>
                            <asp:DropDownList ID="combobox" runat="server" class="form-select" />
                        </div>
                        <div class="mb-3">
                            <label for="tboxTitle" class="form-label">Ad Title:</label>
                            <asp:TextBox ID="tboxTitle" runat="server" class="form-control" />
                        </div>

                        <asp:FileUpload ID="FileUpload1" runat="server" />
                        <asp:Button ID="Button1" runat="server" Text="Upload" OnClick="Button1_Click" />
                        <asp:Image ID="UploadedImage" runat="server" Visible="false" />
                        <asp:Label ID="LabelMessage" runat="server" ForeColor="Red"></asp:Label>


                        <div class="mb-3">
                            <label for="tboxDescription" class="form-label">Product Description:</label>
                            <asp:TextBox ID="tboxDescription" runat="server" class="form-control" TextMode="MultiLine"
                                Rows="4" />
                        </div>

                        <div class="mb-3">
                            <label for="tboxPrice" class="form-label">Product Price:</label>
                            <div class="input-group">
                                <asp:TextBox ID="tboxPrice" runat="server" class="form-control"
                                    Style="max-width: 150px;" />
                                <span class="input-group-text">TL</span>
                            </div>
                        </div>
                        <div class="d-flex justify-content-between align-items-center">
                            <asp:Button ID="btnSend" runat="server" OnClick="btnSend_Click" Text="Submit Ad"
                                class="btn btn-primary" />
                            <asp:Label ID="lblMessage" runat="server" ForeColor="Green" Visible="false" />
                        </div>
                    </div>
                </div>
            </div>
        </form>

    </asp:Content>
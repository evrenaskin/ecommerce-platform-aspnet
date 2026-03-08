<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="ContactPage.aspx.cs"
    Inherits="Sahidencom.ContactPage" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div class="d-flex justify-content-center align-items-center vh-100 bg-light">
            <div class="p-4 rounded shadow"
                style="background-color: white; width: 100%; max-width: 500px; padding: 20px; border-radius: 10px; box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);">
                <h2 class="text-center mb-4 fw-bold">Contact</h2>
                <form id="form1" runat="server" class="needs-validation">
                    <div class="mb-3">
                        <label for="tboxName" class="form-label">Name</label>
                        <asp:TextBox ID="tboxName" runat="server" class="form-control" placeholder="Enter your name"
                            ToolTip="Enter your name"></asp:TextBox>
                    </div>

                    <div class="mb-3">
                        <label for="tboxMail" class="form-label">Email Address</label>
                        <asp:TextBox ID="tboxMail" runat="server" class="form-control" TextMode="Email"
                            placeholder="Enter your email address" ToolTip="Enter your email address"></asp:TextBox>
                    </div>

                    <div class="mb-3">
                        <label for="tboxSubject" class="form-label">Subject</label>
                        <asp:TextBox ID="tboxSubject" runat="server" class="form-control" placeholder="Enter subject"
                            ToolTip="Enter subject"></asp:TextBox>
                    </div>

                    <div class="mb-3">
                        <label for="tboxMessage" class="form-label">Your Message</label>
                        <asp:TextBox ID="tboxMessage" runat="server" class="form-control" TextMode="MultiLine"
                            placeholder="Write your message" ToolTip="Write your message" Style="height: 150px;">
                        </asp:TextBox>
                    </div>

                    <div class="text-center">
                        <asp:Button ID="btnSend" runat="server" OnClick="btnSend_Click" Text="Send Message"
                            CssClass="btn btn-primary btn-lg w-100" />
                    </div>
                    <div class="text-center mt-3">
                        <asp:Label ID="lblMessage" runat="server" ForeColor="Green" Visible="false" CssClass="fw-bold">
                        </asp:Label>
                    </div>
                </form>
            </div>
        </div>
    </asp:Content>
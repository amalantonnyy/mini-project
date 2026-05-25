
<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="category.aspx.cs" Inherits="flower_nursery.cat1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td>Category</td>
            <td>
                <asp:TextBox ID="txtcategory" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtcategory" ErrorMessage="* Enter category name" ForeColor="Red" ValidationGroup="ok"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtcategory" ErrorMessage="Enter Alphabets" ValidationExpression="[A-Za-z]*$" ValidationGroup="ok" ForeColor="Red"></asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>Image</td>
            <td>
                <asp:FileUpload ID="FileUpload1" runat="server" />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="FileUpload1" ErrorMessage="* Upload image" ForeColor="Red" ValidationGroup="ok"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Image ID="Image3" runat="server" Width="80px" Height="91px" />
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Button ID="submitbtn" runat="server" Font-Bold="True" Font-Italic="True" Text="INSERT" Width="96px" OnClick="submitbtn_Click"  ValidationGroup="ok" />
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Repeater ID="Repeater1" runat="server">
                      <HeaderTemplate>
                        <table border="1" id="example" class="table table-striped table-fixed table-dark">
                            <thead>
                            <tr>
                                <th>Category Name</th>
                              
                                 <th>Image</th>
                                <th>Action</th>
                                <th>Action</th>
                            </tr>
                                </thead>
                            <tbody>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr> 
                            <td><%# Eval("cname") %></td>

                          
                           
                            <td><asp:Image ID="Image2" runat="server" Height="70px" ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("cimage"),0,((byte[])Eval("cimage")).Length) %>' Width="124px" /></td>
                            <td>
                                
                                <asp:Button ID="btn_edit" OnClick="btn_edit_Click" CommandName='<%# Eval("cid") %>' runat="server" Text="Edit"  /></td>
                            <td>
                                <asp:Button ID="btn_delete"  OnClick="btn_delete_Click" CommandName='<%# Eval("cid") %>' runat="server" Text="Delete"  /></td>
                               </tr>
                            
                    </ItemTemplate>
                    <FooterTemplate>
                        </tbody>
                        </table>
                    </FooterTemplate>

                </asp:Repeater>
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
     <script src="datatable/js/code.jquery.com_jquery-3.7.0.js"></script>
        <script src="datatable/js/cdn.datatables.net_1.13.6_js_jquery.dataTables.min.js"></script>
        <script src="datatable/js/cdn.datatables.net_buttons_2.4.1_js_dataTables.buttons.min.js"></script>
        <script src="datatable/js/cdnjs.cloudflare.com_ajax_libs_jszip_3.10.1_jszip.min.js"></script>
        <script src="datatable/js/cdnjs.cloudflare.com_ajax_libs_pdfmake_0.1.53_pdfmake.min.js"></script>
        <script src="datatable/js/cdnjs.cloudflare.com_ajax_libs_pdfmake_0.1.53_vfs_fonts.js"></script>
        <script src="datatable/js/cdn.datatables.net_buttons_2.4.1_js_buttons.html5.min.js"></script>
        <script src="datatable/js/cdn.datatables.net_buttons_2.4.1_js_buttons.print.min.js"></script>

   <script>
       $(document).ready(function () {
           $('#example').DataTable({
               dom: 'Bfrtip',
               buttons: [
                   'copy', 'csv', 'excel', 'pdf', 'print'
               ]
           });
       });
   </script> 
</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="plants.aspx.cs" Inherits="flower_nursery.plants" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            height: 23px;
        }
        .auto-style3 {
            height: 30px;
        }
        .auto-style4 {
            height: 29px;
        }
        .auto-style5 {
            height: 35px;
        }
        .auto-style6 {
            height: 25px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style5">Plant name</td>
            <td class="auto-style5">
                <asp:TextBox ID="txtpname" runat="server" ValidationGroup="ok"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtpname" ErrorMessage="* Enter plant name" ForeColor="Red" ValidationGroup="ok"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator5" runat="server" ControlToValidate="txtpname" ErrorMessage="Plant name must be alphabet" ForeColor="Red" ValidationExpression="[A-Za-z]*$" ValidationGroup="ok"></asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style6"></td>
            <td class="auto-style6"></td>
        </tr>
        <tr>
            <td>Category</td>
            <td>
                <asp:DropDownList ID="dropcat" runat="server">
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="dropcat" ErrorMessage="* Select category" ForeColor="Red" ValidationGroup="ok"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style2"></td>
            <td class="auto-style2"></td>
        </tr>
        <tr>
            <td class="auto-style4">Price</td>
            <td class="auto-style4">
                <asp:TextBox ID="pricetxt" runat="server" ValidationGroup="[0-9]*$"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="pricetxt" ErrorMessage="* Enter plant Price" ForeColor="Red" ValidationGroup="ok"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="pricetxt" ErrorMessage="* Price must be numerical" ValidationExpression="[0-9]*$" ValidationGroup="ok" ForeColor="Red"></asp:RegularExpressionValidator>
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
                &nbsp;</td>
        </tr>
            <td>Plant description</td>
            <td>
                <asp:TextBox ID="txtdesc" runat="server" ValidationGroup="ok"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtdesc" ErrorMessage="* Add description" ForeColor="Red" ValidationGroup="ok"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator6" runat="server" ControlToValidate="txtdesc" ErrorMessage="description must be alphabet" ForeColor="Red" ValidationExpression="[A-Za-z]*$" ValidationGroup="ok"></asp:RegularExpressionValidator>
                <br />
                <br />
            </td>
        </tr>
         <tr>
            <td class="auto-style4">Stock</td>
            <td class="auto-style4">
                <asp:TextBox ID="TextBox1" runat="server" ValidationGroup="[0-9]*$"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="TextBox1" ErrorMessage="* Add Stock" ForeColor="Red" ValidationGroup="ok"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server" ControlToValidate="TextBox1" ErrorMessage="* Stock must be numerical" ValidationExpression="[0-9]*$" ValidationGroup="ok" ForeColor="Red"></asp:RegularExpressionValidator>
            </td>
        <tr>
            <td class="auto-style3"></td>
            <td class="auto-style3">
                <asp:Image ID="Image3" runat="server" Height="72px" Width="71px" />
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Button ID="inserttxt" runat="server" Font-Bold="True" Font-Italic="True" OnClick="inserttxt_Click" Text="INSERT" Width="79px"  ValidationGroup="ok" />
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Repeater ID="Repeater1" runat="server">

                <HeaderTemplate>
                        <table border="1" id="example" class="table table-striped table-fixed table-dark">
                            <thead>
                            <tr>
                                <th>Plant Name</th>
                                <th>Plant Category</th>
                                 <th>Price</th>
                                <th>Stock</th>
                                 <th>Image</th>
                                <th>Action</th>
                                   <th>Action</th>
                            </tr>
                                </thead>
                            <tbody>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr> 
                            <td><%# Eval("pname") %></td>
                            <td><%# Eval("cid") %></td>
                             <td><%# Eval("price") %></td>
                            <td><%# Eval("stock") %></td>
                           
                            <td><asp:Image ID="Image2" runat="server" Height="70px" ImageUrl='<%# "data:image/png;base64,"+Convert.ToBase64String((byte[])Eval("image"),0,((byte[])Eval("image")).Length) %>' Width="124px" /></td>
                            <td>
                                
                                <asp:Button ID="btn_edit" OnClick="btn_edit_Click" CommandName='<%# Eval("pid") %>' runat="server" Text="Edit"  /></td>
                            <td>
                                <asp:Button ID="btn_delete" OnClick="btn_delete_Click" CommandName='<%# Eval("pid") %>' runat="server" Text="Delete"  /></td>
                               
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
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                &nbsp;</td>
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

tableextension 70101 "HR Employee EXT" extends "D01 HR Employee"
{
    fields
    {
        field(472; "D01 Designation Description"; Text[50])
        {
            Caption = 'D01 Designation Description';
            FieldClass = FlowField;
            CalcFormula = lookup("D01 HR Master Group"."D01 Description" where("D01 Type" = filter(Designations), "D01 Code" = field("D01 Designation")));

        }
        
    }
}

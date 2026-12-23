import PlLaw.Ext

/-! DU/2020/782: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_782
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2010/489" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2019/1186" => .uchylony
  | "DU/2019/1317" => .uchylony
  | "DU/2020/174" => .uchylony
  | "DU/2020/177" => .uchylony
  | "DU/2020/276" => .uchylony
  | "DU/2020/282" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/293" => .uchylony
  | "DU/2020/310" => .uchylony
  | "DU/2020/471" => .obowiazujacy
  | "DU/2020/65" => .uchylony
  | "DU/2020/695" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/284"⟩, ⟨0, "DU/1989/163"⟩, ⟨141, "DU/1991/24"⟩, ⟨145, "DU/1994/414"⟩, ⟨152, "DU/2020/284"⟩, ⟨152, "DU/2020/471"⟩, ⟨152, "DU/1997/741"⟩, ⟨153, "DU/2020/471"⟩, ⟨153, "DU/2003/717"⟩, ⟨154, "DU/2003/1568"⟩, ⟨161, "DU/2011/1385"⟩, ⟨162, "DU/2020/284"⟩, ⟨162, "DU/2020/695"⟩, ⟨162, "DU/2017/1566"⟩, ⟨165, "DU/2020/471"⟩, ⟨165, "DU/2020/695"⟩, ⟨204, "DU/2020/284"⟩, ⟨204, "DU/2010/489"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/276"⟩, ⟨141, "DU/2020/174"⟩, ⟨145, "DU/2019/1186"⟩, ⟨152, "DU/2020/65"⟩, ⟨153, "DU/2020/293"⟩, ⟨154, "DU/2020/282"⟩, ⟨161, "DU/2019/1317"⟩, ⟨162, "DU/2020/310"⟩, ⟨204, "DU/2020/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_782

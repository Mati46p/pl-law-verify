import PlLaw.Ext

/-! DU/2021/1621: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1621
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/24" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2018/128" => .uchylony
  | "DU/2018/1924" => .uchylony
  | "DU/2019/1205" => .uchylony
  | "DU/2019/303" => .obowiazujacy
  | "DU/2020/1300" => .uchylony
  | "DU/2021/1100" => .uchylony
  | "DU/2021/1133" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1535" => .obowiazujacy
  | "DU/2021/266" => .uchylony
  | "DU/2021/291" => .uchylony
  | "DU/2021/353" => .obowiazujacy
  | "DU/2021/419" => .uchylony
  | "DU/2021/423" => .uchylony
  | "DU/2021/432" => .obowiazujacy
  | "DU/2021/619" => .obowiazujacy
  | "DU/2021/794" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/432"⟩, ⟨0, "DU/2021/619"⟩, ⟨0, "DU/1998/887"⟩, ⟨71, "DU/2021/1535"⟩, ⟨71, "DU/1991/24"⟩, ⟨72, "DU/2021/353"⟩, ⟨72, "DU/2021/794"⟩, ⟨72, "DU/1998/1118"⟩, ⟨96, "DU/1999/636"⟩, ⟨117, "DU/2002/1673"⟩, ⟨127, "DU/2003/1268"⟩, ⟨138, "DU/2021/1162"⟩, ⟨139, "DU/2008/1656"⟩, ⟨140, "DU/2009/800"⟩, ⟨141, "DU/2019/303"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/423"⟩, ⟨71, "DU/2021/266"⟩, ⟨72, "DU/2021/291"⟩, ⟨96, "DU/2021/1133"⟩, ⟨117, "DU/2019/1205"⟩, ⟨127, "DU/2020/1300"⟩, ⟨138, "DU/2021/1100"⟩, ⟨138, "DU/2004/1001"⟩, ⟨139, "DU/2018/1924"⟩, ⟨140, "DU/2018/128"⟩, ⟨141, "DU/2021/419"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1621

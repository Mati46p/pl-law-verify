import PlLaw.Ext

/-! DU/2024/1717: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1717
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/511" => .obowiazujacy
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1385"⟩, ⟨18, "DU/1990/179"⟩, ⟨19, "DU/1990/462"⟩, ⟨20, "DU/1991/400"⟩, ⟨21, "DU/1992/86"⟩, ⟨22, "DU/1996/622"⟩, ⟨23, "DU/1997/741"⟩, ⟨26, "DU/2001/906"⟩, ⟨53, "DU/2002/558"⟩, ⟨56, "DU/2005/565"⟩, ⟨57, "DU/2006/1658"⟩, ⟨60, "DU/2009/1240"⟩, ⟨61, "DU/2012/1529"⟩, ⟨62, "DU/2018/2161"⟩, ⟨76, "DU/2020/374"⟩, ⟨77, "DU/2022/1079"⟩, ⟨78, "DU/2023/511"⟩, ⟨81, "DU/2023/1234"⟩, ⟨84, "DU/2024/1473"⟩, ⟨101, "DU/2002/558"⟩, ⟨112, "DU/2024/1572"⟩, ⟨119, "DU/2009/700"⟩, ⟨120, "DU/2015/1265"⟩, ⟨121, "DU/2023/1113"⟩, ⟨125, "DU/2017/1566"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨17, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1717

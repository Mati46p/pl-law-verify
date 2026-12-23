import PlLaw.Ext

/-! DU/2020/471: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_471
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/881" => .obowiazujacy
  | "DU/2006/1354" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/1377" => .uchylony
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2019/1589" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/414"⟩, ⟨153, "DU/1985/60"⟩, ⟨160, "DU/1991/351"⟩, ⟨182, "DU/1995/78"⟩, ⟨185, "DU/1997/348"⟩, ⟨197, "DU/1997/741"⟩, ⟨198, "DU/2001/747"⟩, ⟨204, "DU/2001/906"⟩, ⟨207, "DU/2003/717"⟩, ⟨214, "DU/2003/721"⟩, ⟨218, "DU/2004/880"⟩, ⟨221, "DU/2004/881"⟩, ⟨233, "DU/2006/1354"⟩, ⟨234, "DU/2006/1635"⟩, ⟨238, "DU/2008/1227"⟩, ⟨241, "DU/2009/340"⟩, ⟨242, "DU/2010/675"⟩, ⟨243, "DU/2010/963"⟩, ⟨247, "DU/2014/40"⟩, ⟨248, "DU/2014/1200"⟩, ⟨250, "DU/2019/630"⟩, ⟨251, "DU/2019/1589"⟩, ⟨281, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨244, "DU/2011/1377"⟩, ⟨249, "DU/2018/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_471

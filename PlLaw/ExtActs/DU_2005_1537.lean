import PlLaw.Ext

/-! DU/2005/1537: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1537
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2005/1538"⟩, ⟨3, "DU/2005/1539"⟩, ⟨4, "DU/2004/1546"⟩, ⟨5, "DU/2000/1099"⟩, ⟨6, "DU/2022/1488"⟩, ⟨39, "DU/2001/1351"⟩, ⟨40, "DU/1997/939"⟩, ⟨124, "DU/2006/1119"⟩, ⟨125, "DU/1964/93"⟩, ⟨136, "DU/1997/939"⟩, ⟨175, "DU/1964/296"⟩, ⟨231, "DU/2016/996"⟩, ⟨242, "DU/1960/168"⟩, ⟨262, "DU/1960/168"⟩, ⟨327, "DU/1997/939"⟩, ⟨346, "DU/1960/168"⟩, ⟨374, "DU/1960/168"⟩, ⟨377, "DU/2020/2320"⟩, ⟨377, "DU/2002/1204"⟩, ⟨378, "DU/2002/1204"⟩, ⟨404, "DU/1966/151"⟩, ⟨425, "DU/2002/1204"⟩, ⟨448, "DU/2012/1529"⟩, ⟨448, "DU/2020/2320"⟩, ⟨463, "DU/2012/1529"⟩, ⟨463, "DU/2020/2320"⟩, ⟨483, "DU/2006/1119"⟩, ⟨484, "DU/2006/1119"⟩, ⟨490, "DU/2024/1221"⟩, ⟨508, "DU/2018/646"⟩, ⟨517, "DU/2005/565"⟩, ⟨524, "DU/1997/555"⟩, ⟨525, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨554, "DU/1997/754"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1537

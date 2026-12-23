import PlLaw.Ext

/-! DU/2008/865: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_865
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2011/981"⟩, ⟨7, "DU/2013/21"⟩, ⟨8, "DU/2001/18"⟩, ⟨13, "DU/2011/981"⟩, ⟨14, "DU/2011/981"⟩, ⟨22, "DU/2011/981"⟩, ⟨23, "DU/2001/627"⟩, ⟨33, "DU/2008/1227"⟩, ⟨34, "DU/2011/981"⟩, ⟨37, "DU/2001/627"⟩, ⟨38, "DU/2001/627"⟩, ⟨39, "DU/2001/627"⟩, ⟨40, "DU/2001/627"⟩, ⟨44, "DU/1989/163"⟩, ⟨47, "DU/2001/627"⟩, ⟨53, "DU/2011/322"⟩, ⟨151, "DU/1960/168"⟩, ⟨157, "DU/2011/981"⟩, ⟨159, "DU/2011/981"⟩, ⟨160, "DU/2011/981"⟩, ⟨189, "DU/2001/627"⟩, ⟨190, "DU/2008/1227"⟩, ⟨191, "DU/2008/1227"⟩, ⟨193, "DU/2008/1227"⟩, ⟨213, "DU/1960/168"⟩, ⟨216, "DU/1960/168"⟩, ⟨219, "DU/2008/1227"⟩, ⟨243, "DU/2008/1227"⟩, ⟨244, "DU/2008/1227"⟩, ⟨252, "DU/2013/21"⟩, ⟨254, "DU/2013/21"⟩, ⟨258, "DU/2001/627"⟩, ⟨272, "DU/2013/21"⟩, ⟨282, "DU/1995/78"⟩, ⟨283, "DU/2001/627"⟩, ⟨284, "DU/2017/1566"⟩, ⟨285, "DU/2004/880"⟩, ⟨286, "DU/2005/1399"⟩, ⟨290, "DU/2001/627"⟩, ⟨307, "DU/2011/981"⟩, ⟨386, "DU/2001/627"⟩, ⟨388, "DU/2001/627"⟩, ⟨398, "DU/2001/627"⟩, ⟨399, "DU/2001/627"⟩, ⟨403, "DU/2008/1227"⟩, ⟨416, "DU/2011/981"⟩, ⟨417, "DU/2011/981"⟩, ⟨418, "DU/2011/981"⟩, ⟨419, "DU/2011/981"⟩, ⟨425, "DU/2008/1227"⟩, ⟨434, "DU/1960/168"⟩, ⟨496, "DU/2001/627"⟩, ⟨501, "DU/2001/1085"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨15, "DU/2001/628"⟩, ⟨155, "DU/2001/628"⟩, ⟨180, "DU/2001/628"⟩, ⟨267, "DU/2001/628"⟩, ⟨417, "DU/2001/628"⟩, ⟨477, "DU/2001/628"⟩, ⟨487, "DU/2001/628"⟩, ⟨500, "DU/2001/628"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_865

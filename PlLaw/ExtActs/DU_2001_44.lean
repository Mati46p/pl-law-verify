import PlLaw.Ext

/-! DU/2001/44: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_44
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1996/584" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2022/1370" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨71, "DU/2016/1947"⟩, ⟨81, "DU/2022/24"⟩, ⟨101, "DU/2022/1370"⟩, ⟨102, "DU/2023/588"⟩, ⟨113, "DU/2022/1370"⟩, ⟨114, "DU/2023/588"⟩, ⟨126, "DU/2023/588"⟩, ⟨224, "DU/2006/1225"⟩, ⟨225, "DU/2001/811"⟩, ⟨231, "DU/2004/593"⟩, ⟨232, "DU/2004/593"⟩, ⟨235, "DU/2004/593"⟩, ⟨236, "DU/2004/593"⟩, ⟨299, "DU/1960/168"⟩, ⟨300, "DU/1960/168"⟩, ⟨337, "DU/2020/2320"⟩, ⟨342, "DU/1960/168"⟩, ⟨343, "DU/1960/168"⟩, ⟨346, "DU/1960/168"⟩, ⟨354, "DU/2004/535"⟩, ⟨387, "DU/1974/141"⟩, ⟨430, "DU/1960/168"⟩, ⟨492, "DU/2018/646"⟩, ⟨509, "DU/2018/646"⟩, ⟨612, "DU/1960/168"⟩, ⟨664, "DU/1998/1118"⟩, ⟨719, "DU/1997/926"⟩, ⟨752, "DU/2018/646"⟩, ⟨763, "DU/1960/168"⟩, ⟨874, "DU/1997/926"⟩, ⟨874, "DU/1960/168"⟩, ⟨875, "DU/2023/588"⟩, ⟨875, "DU/2022/1370"⟩, ⟨880, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨881, "DU/1996/584"⟩, ⟨897, "DU/1996/584"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_44

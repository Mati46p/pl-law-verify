import PlLaw.Ext

/-! DU/2023/1972: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1972
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/332" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | "DU/2018/1115" => .obowiazujacy
  | "DU/2018/2024" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2021/2469" => .obowiazujacy
  | "DU/2021/97" => .obowiazujacy
  | "DU/2023/1972" => .obowiazujacy
  | "DU/2024/1897" => .obowiazujacy
  | "DU/2025/637" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/535"⟩, ⟨1, "DU/1997/152"⟩, ⟨2, "DU/2006/1410"⟩, ⟨5, "DU/2009/417"⟩, ⟨6, "DU/2011/654"⟩, ⟨10, "DU/2011/657"⟩, ⟨26, "DU/2018/1115"⟩, ⟨29, "DU/2018/646"⟩, ⟨46, "DU/2006/1410"⟩, ⟨112, "DU/2018/2024"⟩, ⟨113, "DU/2021/97"⟩, ⟨114, "DU/2021/2469"⟩, ⟨115, "DU/2024/1897"⟩, ⟨116, "DU/2025/637"⟩, ⟨116, "DU/2023/1972"⟩, ⟨137, "DU/2004/2135"⟩, ⟨147, "DU/2016/65"⟩, ⟨149, "DU/2016/65"⟩, ⟨155, "DU/2005/565"⟩, ⟨159, "DU/2011/657"⟩, ⟨168, "DU/2016/1579"⟩, ⟨187, "DU/2001/1381"⟩, ⟨192, "DU/2011/654"⟩, ⟨193, "DU/2001/1381"⟩, ⟨226, "DU/2011/654"⟩, ⟨227, "DU/2001/1381"⟩, ⟨233, "DU/2016/65"⟩, ⟨251, "DU/2005/565"⟩, ⟨266, "DU/1960/168"⟩, ⟨279, "DU/2001/1381"⟩, ⟨294, "DU/2011/654"⟩, ⟨295, "DU/2011/654"⟩, ⟨302, "DU/2009/417"⟩, ⟨317, "DU/2017/599"⟩, ⟨512, "DU/2018/646"⟩, ⟨546, "DU/1974/141"⟩, ⟨622, "DU/1997/555"⟩, ⟨720, "DU/2002/1679"⟩, ⟨723, "DU/1966/151"⟩, ⟨755, "DU/1966/151"⟩, ⟨760, "DU/1964/296"⟩, ⟨780, "DU/1997/555"⟩, ⟨781, "DU/1997/553"⟩, ⟨804, "DU/1974/141"⟩, ⟨813, "DU/1974/141"⟩, ⟨822, "DU/2001/1148"⟩, ⟨825, "DU/2017/599"⟩, ⟨843, "DU/2017/599"⟩, ⟨844, "DU/2017/599"⟩, ⟨853, "DU/2023/1972"⟩, ⟨854, "DU/2025/637"⟩, ⟨854, "DU/2024/1897"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨847, "DU/1950/332"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1972

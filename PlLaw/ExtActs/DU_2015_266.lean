import PlLaw.Ext

/-! DU/2015/266: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_266
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/95" => .obowiazujacy
  | "DU/2005/289" => .uchylony
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2015/266" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/24" => .uchylony
  | "DU/2021/1331" => .uchylony
  | "DU/2021/324" => .uchylony
  | "DU/2021/36" => .obowiazujacy
  | "DU/2022/1117" => .obowiazujacy
  | "DU/2022/1510" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/2000" => .uchylony
  | "DU/2022/2132" => .uchylony
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2301" => .uchylony
  | "DU/2022/2375" => .obowiazujacy
  | "DU/2022/2509" => .uchylony
  | "DU/2022/2629" => .uchylony
  | "DU/2022/2651" => .uchylony
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/2727" => .obowiazujacy
  | "DU/2022/572" => .uchylony
  | "DU/2022/574" => .uchylony
  | "DU/2022/916" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2015/266"⟩, ⟨1, "DU/2021/2338"⟩, ⟨2, "DU/2022/1117"⟩, ⟨4, "DU/2021/2338"⟩, ⟨5, "DU/2022/1117"⟩, ⟨16, "DU/2004/95"⟩, ⟨17, "DU/2001/1381"⟩, ⟨28, "DU/2022/2375"⟩, ⟨28, "DU/1997/724"⟩, ⟨29, "DU/2021/36"⟩, ⟨30, "DU/2022/1726"⟩, ⟨30, "DU/2022/2185"⟩, ⟨30, "DU/2022/2375"⟩, ⟨30, "DU/2004/880"⟩, ⟨42, "DU/2018/1668"⟩, ⟨43, "DU/2018/1668"⟩, ⟨47, "DU/2006/1225"⟩, ⟨60, "DU/1997/724"⟩, ⟨90, "DU/1997/724"⟩, ⟨203, "DU/2004/95"⟩, ⟨263, "DU/1997/724"⟩, ⟨312, "DU/2018/1668"⟩, ⟨330, "DU/2022/2185"⟩, ⟨330, "DU/1960/168"⟩, ⟨332, "DU/1960/168"⟩, ⟨344, "DU/2018/1668"⟩, ⟨389, "DU/2022/2185"⟩, ⟨389, "DU/1994/83"⟩, ⟨389, "DU/2001/508"⟩, ⟨400, "DU/1960/168"⟩, ⟨403, "DU/1960/168"⟩, ⟨410, "DU/2022/1700"⟩, ⟨410, "DU/2022/2140"⟩, ⟨410, "DU/1974/141"⟩, ⟨412, "DU/1960/168"⟩, ⟨455, "DU/2004/880"⟩, ⟨574, "DU/2022/2727"⟩, ⟨574, "DU/2004/287"⟩, ⟨588, "DU/1974/141"⟩, ⟨618, "DU/2004/287"⟩, ⟨673, "DU/2022/2707"⟩, ⟨673, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1331"⟩, ⟨16, "DU/2019/24"⟩, ⟨17, "DU/2022/2301"⟩, ⟨28, "DU/2022/572"⟩, ⟨30, "DU/2022/916"⟩, ⟨42, "DU/2022/574"⟩, ⟨47, "DU/2022/2132"⟩, ⟨330, "DU/2022/2000"⟩, ⟨389, "DU/2022/2509"⟩, ⟨389, "DU/2021/324"⟩, ⟨410, "DU/2022/1510"⟩, ⟨574, "DU/2022/2629"⟩, ⟨673, "DU/2022/2651"⟩, ⟨708, "DU/2005/289"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_266

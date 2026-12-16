import PlLaw.Ext

/-! DU/2008/1505: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1505
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1996/404" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/777" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/689" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1379" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2001/84" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/1386" => .obowiazujacy
  | "DU/2003/1175" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2005/1417" => .uchylony
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1218" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1195" => .obowiazujacy
  | "DU/2025/1661" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2026/160" => .obowiazujacy
  | "DU/2026/26" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨29, "DU/2006/1592"⟩, ⟨42, "DU/1974/141"⟩, ⟨89, "DU/2009/1240"⟩, ⟨96, "DU/2025/1661"⟩, ⟨196, "DU/2019/2019"⟩, ⟨197, "DU/2016/2259"⟩, ⟨219, "DU/2022/655"⟩, ⟨290, "DU/2016/1579"⟩, ⟨303, "DU/1964/93"⟩, ⟨316, "DU/1964/93"⟩, ⟨331, "DU/1982/214"⟩, ⟨445, "DU/1974/141"⟩, ⟨492, "DU/2006/1592"⟩, ⟨505, "DU/1998/887"⟩, ⟨596, "DU/2006/1592"⟩, ⟨606, "DU/2006/1592"⟩, ⟨614, "DU/2006/1592"⟩, ⟨617, "DU/1974/141"⟩, ⟨644, "DU/1974/141"⟩, ⟨686, "DU/1982/19"⟩, ⟨814, "DU/1964/296"⟩, ⟨939, "DU/2023/1195"⟩, ⟨943, "DU/2025/1661"⟩, ⟨965, "DU/2026/26"⟩, ⟨966, "DU/2025/620"⟩, ⟨967, "DU/2026/160"⟩, ⟨968, "DU/1982/230"⟩, ⟨968, "DU/1983/173"⟩, ⟨968, "DU/1985/49"⟩, ⟨968, "DU/1989/163"⟩, ⟨969, "DU/1991/24"⟩, ⟨969, "DU/1991/75"⟩, ⟨969, "DU/1991/335"⟩, ⟨970, "DU/1991/464"⟩, ⟨970, "DU/1994/414"⟩, ⟨971, "DU/1995/433"⟩, ⟨971, "DU/1995/439"⟩, ⟨971, "DU/1996/777"⟩, ⟨971, "DU/1997/776"⟩, ⟨972, "DU/1998/887"⟩, ⟨973, "DU/1999/689"⟩, ⟨974, "DU/2001/508"⟩, ⟨974, "DU/2000/1158"⟩, ⟨974, "DU/2001/18"⟩, ⟨974, "DU/2000/1321"⟩, ⟨974, "DU/2001/44"⟩, ⟨974, "DU/2001/636"⟩, ⟨974, "DU/2001/1371"⟩, ⟨974, "DU/2001/1381"⟩, ⟨974, "DU/2002/1112"⟩, ⟨974, "DU/2002/1360"⟩, ⟨974, "DU/2002/1386"⟩, ⟨974, "DU/2004/287"⟩, ⟨974, "DU/2004/2135"⟩, ⟨974, "DU/2004/2507"⟩, ⟨975, "DU/2007/331"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨881, "DU/2001/1403"⟩, ⟨883, "DU/2001/1403"⟩, ⟨935, "DU/2006/1217"⟩, ⟨936, "DU/2006/1218"⟩, ⟨970, "DU/1994/96"⟩, ⟨971, "DU/1996/404"⟩, ⟨971, "DU/1996/405"⟩, ⟨974, "DU/2001/84"⟩, ⟨974, "DU/2001/1229"⟩, ⟨974, "DU/2001/1379"⟩, ⟨974, "DU/2001/1403"⟩, ⟨974, "DU/2003/1175"⟩, ⟨974, "DU/2004/94"⟩, ⟨974, "DU/2004/1800"⟩, ⟨975, "DU/2005/1417"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1505

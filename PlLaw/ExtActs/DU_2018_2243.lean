import PlLaw.Ext

/-! DU/2018/2243: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2243
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/1925" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/1252" => .uchylony
  | "DU/2016/1771" => .uchylony
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/477" => .uchylony
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1373" => .uchylony
  | "DU/2017/1523" => .uchylony
  | "DU/2017/1768" => .uchylony
  | "DU/2017/1934" => .uchylony
  | "DU/2017/1937" => .uchylony
  | "DU/2017/2003" => .uchylony
  | "DU/2017/2065" => .uchylony
  | "DU/2017/2077" => .uchylony
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2017/2491" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1036" => .uchylony
  | "DU/2018/1075" => .obowiazujacy
  | "DU/2018/1076" => .obowiazujacy
  | "DU/2018/1182" => .uchylony
  | "DU/2018/1355" => .uchylony
  | "DU/2018/1417" => .uchylony
  | "DU/2018/1608" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1637" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1693" => .obowiazujacy
  | "DU/2018/1735" => .obowiazujacy
  | "DU/2018/2024" => .obowiazujacy
  | "DU/2018/2038" => .uchylony
  | "DU/2018/2187" => .uchylony
  | "DU/2018/2193" => .obowiazujacy
  | "DU/2018/2210" => .uchylony
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/291" => .uchylony
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/483" => .uchylony
  | "DU/2018/62" => .obowiazujacy
  | "DU/2018/621" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/685" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2018/798" => .uchylony
  | "DU/2018/917" => .uchylony
  | "DU/2018/999" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1992/86"⟩, ⟨6, "DU/1997/939"⟩, ⟨17, "DU/1997/938"⟩, ⟨18, "DU/1997/940"⟩, ⟨21, "DU/2000/718"⟩, ⟨28, "DU/2018/2215"⟩, ⟨28, "DU/2004/1546"⟩, ⟨44, "DU/2005/1537"⟩, ⟨53, "DU/2005/1538"⟩, ⟨67, "DU/2018/650"⟩, ⟨67, "DU/2018/685"⟩, ⟨67, "DU/2018/1075"⟩, ⟨67, "DU/2018/2215"⟩, ⟨67, "DU/2006/1119"⟩, ⟨99, "DU/2018/650"⟩, ⟨99, "DU/2018/1637"⟩, ⟨99, "DU/2018/1669"⟩, ⟨99, "DU/2007/331"⟩, ⟨106, "DU/2012/855"⟩, ⟨107, "DU/2011/1175"⟩, ⟨113, "DU/2015/238"⟩, ⟨134, "DU/2018/650"⟩, ⟨134, "DU/2015/1513"⟩, ⟨135, "DU/2018/2215"⟩, ⟨135, "DU/2015/1348"⟩, ⟨139, "DU/2018/1000"⟩, ⟨139, "DU/2018/1669"⟩, ⟨139, "DU/2018/2215"⟩, ⟨139, "DU/2015/1844"⟩, ⟨140, "DU/2015/1925"⟩, ⟨143, "DU/2017/2491"⟩, ⟨143, "DU/2018/685"⟩, ⟨143, "DU/2018/723"⟩, ⟨143, "DU/2018/1637"⟩, ⟨143, "DU/2016/996"⟩, ⟨152, "DU/2018/1669"⟩, ⟨152, "DU/2018/1735"⟩, ⟨152, "DU/2018/2024"⟩, ⟨152, "DU/2016/2259"⟩, ⟨153, "DU/2017/1089"⟩, ⟨153, "DU/2018/398"⟩, ⟨153, "DU/2018/1669"⟩, ⟨153, "DU/2018/2193"⟩, ⟨161, "DU/2017/2486"⟩, ⟨171, "DU/2018/1000"⟩, ⟨171, "DU/2018/1076"⟩, ⟨171, "DU/2018/1608"⟩, ⟨171, "DU/2018/1629"⟩, ⟨171, "DU/2018/2215"⟩, ⟨171, "DU/1974/141"⟩, ⟨195, "DU/2018/62"⟩, ⟨195, "DU/2018/1000"⟩, ⟨195, "DU/2018/1366"⟩, ⟨195, "DU/2018/1669"⟩, ⟨195, "DU/2018/1693"⟩, ⟨195, "DU/2009/1240"⟩, ⟨205, "DU/2009/1240"⟩, ⟨247, "DU/2017/2486"⟩, ⟨247, "DU/2018/2215"⟩, ⟨247, "DU/2003/1153"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1036"⟩, ⟨6, "DU/2018/2187"⟩, ⟨17, "DU/2017/1373"⟩, ⟨18, "DU/2016/1771"⟩, ⟨21, "DU/2017/1523"⟩, ⟨28, "DU/2018/1355"⟩, ⟨43, "DU/2016/1252"⟩, ⟨44, "DU/2018/1417"⟩, ⟨53, "DU/2017/1768"⟩, ⟨67, "DU/2018/621"⟩, ⟨99, "DU/2018/798"⟩, ⟨106, "DU/2017/2065"⟩, ⟨107, "DU/2017/2003"⟩, ⟨113, "DU/2018/483"⟩, ⟨134, "DU/2017/1934"⟩, ⟨135, "DU/2018/2038"⟩, ⟨139, "DU/2018/999"⟩, ⟨143, "DU/2017/1937"⟩, ⟨152, "DU/2018/1182"⟩, ⟨161, "DU/2018/2210"⟩, ⟨171, "DU/2018/917"⟩, ⟨195, "DU/2017/2077"⟩, ⟨205, "DU/2018/291"⟩, ⟨247, "DU/2016/477"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2243

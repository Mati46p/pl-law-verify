import PlLaw.Ext

/-! DU/2016/188: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_188
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/117" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1824" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2010/1465" => .obowiazujacy
  | "DU/2011/398" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2012/637" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/170" => .uchylony
  | "DU/2013/737" => .uchylony
  | "DU/2013/966" => .uchylony
  | "DU/2013/982" => .uchylony
  | "DU/2013/984" => .obowiazujacy
  | "DU/2014/1097" => .uchylony
  | "DU/2014/1175" => .obowiazujacy
  | "DU/2014/1682" => .obowiazujacy
  | "DU/2014/598" => .obowiazujacy
  | "DU/2015/1220" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/1242" => .uchylony
  | "DU/2015/133" => .uchylony
  | "DU/2015/693" => .obowiazujacy
  | "DU/2015/965" => .uchylony
  | "DU/2016/1037" => .uchylony
  | "DU/2016/1250" => .obowiazujacy
  | "DU/2016/1255" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1583" => .obowiazujacy
  | "DU/2016/1807" => .obowiazujacy
  | "DU/2016/188" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/277" => .uchylony
  | "DU/2016/296" => .uchylony
  | "DU/2016/615" => .obowiazujacy
  | "DU/2016/708" => .uchylony
  | "DU/2016/871" => .uchylony
  | "DU/2016/887" => .uchylony
  | "DU/2016/930" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1579"⟩, ⟨0, "DU/2016/188"⟩, ⟨0, "DU/2016/366"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2016/188"⟩, ⟨3, "DU/2016/366"⟩, ⟨7, "DU/1974/117"⟩, ⟨8, "DU/1991/24"⟩, ⟨9, "DU/1991/75"⟩, ⟨10, "DU/1994/36"⟩, ⟨11, "DU/1994/214"⟩, ⟨12, "DU/1998/1118"⟩, ⟨13, "DU/2001/1070"⟩, ⟨14, "DU/2015/1442"⟩, ⟨14, "DU/2016/1807"⟩, ⟨14, "DU/2002/1673"⟩, ⟨15, "DU/2002/1674"⟩, ⟨16, "DU/2013/1650"⟩, ⟨16, "DU/2014/1175"⟩, ⟨16, "DU/2014/1682"⟩, ⟨16, "DU/2003/1268"⟩, ⟨17, "DU/2014/598"⟩, ⟨17, "DU/2014/1682"⟩, ⟨17, "DU/2004/1252"⟩, ⟨18, "DU/2006/1824"⟩, ⟨18, "DU/2010/1465"⟩, ⟨18, "DU/2011/696"⟩, ⟨19, "DU/2008/1507"⟩, ⟨20, "DU/2015/1240"⟩, ⟨20, "DU/2016/615"⟩, ⟨20, "DU/2008/1656"⟩, ⟨21, "DU/2009/800"⟩, ⟨21, "DU/2011/398"⟩, ⟨21, "DU/2012/637"⟩, ⟨22, "DU/2012/637"⟩, ⟨43, "DU/2013/984"⟩, ⟨43, "DU/2015/693"⟩, ⟨43, "DU/2015/1220"⟩, ⟨43, "DU/2016/195"⟩, ⟨43, "DU/2016/1250"⟩, ⟨43, "DU/2001/734"⟩, ⟨44, "DU/2016/1583"⟩, ⟨44, "DU/2004/593"⟩, ⟨51, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/296"⟩, ⟨7, "DU/2016/871"⟩, ⟨8, "DU/2016/277"⟩, ⟨9, "DU/2016/1255"⟩, ⟨10, "DU/2016/1037"⟩, ⟨11, "DU/2016/708"⟩, ⟨12, "DU/2016/887"⟩, ⟨13, "DU/2015/133"⟩, ⟨14, "DU/2015/1242"⟩, ⟨15, "DU/2013/737"⟩, ⟨16, "DU/2013/982"⟩, ⟨17, "DU/2013/170"⟩, ⟨19, "DU/2014/1097"⟩, ⟨20, "DU/2015/965"⟩, ⟨43, "DU/2013/966"⟩, ⟨44, "DU/2016/930"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_188

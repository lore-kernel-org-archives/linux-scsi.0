Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681724;
	b=mk2sRVVcT8RcWvbXrFUDcMWnH2RTs6bPJkAjptgGHYVVVtfcraRJejvPRc5QOx2fcx6u
	 n/E9e3H87VoHYYpfeve4bSkmbeJbps5ZZLabqtHqj7SKeUqDHqnrDigPY7LR1LXc8do0H
	 GGpDb/1ns+L3tlmk/Gs8QszENeR0QRFkO8AA9dTslb4jmOdNAu3UNUMWQoFeqLndrkEvE
	 t+3U3LXKE/B2EPCCE7erZyNzRLaJLISeAs4yCCnpGIXtoskV5W+ULD69APgh6PKni4u6O
	 obsBBnnftdU/+RQku7o/zjIygtbDErbVpak8e8IhprVhTqqb0oCkmOnjIk0irRm3yQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681724;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=+uQmrLDSqifH0wjDN2MOfknZ18hGx5DDKYVfXgJyBgg=;
	b=VInbVnMABZrgaEUcUDxDGWmtIvi3nEiG+blb4fFYaCejUEB0xq0+55G4l+r/PEBgSbiS
	 03JEnl488J2aoT+piu3z6NcHoTm3Jc01B71ZXtG4L4qleCIyMUfS0m4TnjTuIgu4u0AbL
	 6XldhPLnjEYKi9cAQ6NzpErIwOpmL5W27KYXgb1exXnEJHF+eRBXkws3Ir6pIjKFEQ3V8
	 7WuEXjfopcV0iidjr6Dyp16wNFan1zRw2yFySycMkOYcSuRagTEuMW5F9i0RQz5ozo9GA
	 dSGPXlwyPrsN1bBRled/drMSSToHSkN4t2JzCdLayZO2qNqX0niYLbuN51SZ8yUcw4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iokpp.de;
	spf=none smtp.mailfrom=iokpp.de;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=LFEDImRc;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=pH6VLCP7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6221D606A33F;
	Mon,  7 Dec 2026 22:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6221D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=iokpp.de
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=iokpp.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=iokpp.de header.i=@iokpp.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=LFEDImRc;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=pH6VLCP7
ARC-Seal: i=1; a=rsa-sha256; t=1796681683; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=tdj8KikfzmQa4a0k4AwcGtMdjXWxqLbkwfuOw+ZSWQXvnGk4c6uglcfPFTEYQpgZD0
    rtwjNWr6D5O105aB+Ljor8uxwJa4FBBf7dokWSWT6TCOzVxq8vedYPXEwh3A07CS9q3+
    Yjxaf3FX+px1c9hTxrtfk8EUl+cV7pLZhe+kWR/0BZoituoduxPSNWviC7CXuqOD5Xjb
    fH5eaUElTW0EzjxR3MzM42M1uwrnzPpZvR+D6GxefBb0YF3/UYUsTxMZMuh7HTC6dszf
    H9/UFhxWKUuvsb7nWxidIoXawhUExHvhyLKkSqOJHTQnI297BXtxMwzD4Xjy/dGKg8uZ
    Rw/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796681683;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=+uQmrLDSqifH0wjDN2MOfknZ18hGx5DDKYVfXgJyBgg=;
    b=VjnKEN0oSa/1ZarrrrHANSjiQxw2frbuqMc2hzMvO/UfJYBokXTtnIt9Hsiwd0HXNx
    QpqZERWN0pRxgGJGJgWuETk8IERXTuBeic11z+XlGGkXwylyPku2PCHhh1MbmZcG6tGS
    ghO+gWnDl5UjkTYJX13amEtozAOz/5WHX5pf89WHPxRWiFKW8HVLczkaxAf3HEtcNrxm
    TuuDmcV0KVxQ4nlpQrpFYzV0TzpsNiofogpfk7lc0gM3QjoZxkXocHe4C2cWz3M598qv
    X7xCCM5JpldiT12+gg24+nuM4pulz8fBJ9LlMEl3HzJMxHx20Bey1w+RPWJk4EFwZrN9
    uZAw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796681683;
    s=strato-dkim-0002; d=iokpp.de;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=+uQmrLDSqifH0wjDN2MOfknZ18hGx5DDKYVfXgJyBgg=;
    b=LFEDImRcCLe40/rOK1OYf4NO0h4BjLWVPugL8fVrXOmMpTvId0ZDnI8ydi1CQX11+x
    zEekj4wxCNKGbm/VrGVs7C6/GyO3js3QLuD8dB2vlHjNfmogvcClGSiQ86wU7x3H1HK1
    zfMhgvAxvJV8trvHVRB8XRFrr82UoBZ9vWRi6hO20TPSzmxxc8az+GxJNJ3To36QNRKt
    SnoREGB1xWun0zd0PVmhvB9IRbXlvLOLxp35/8bh7951VX/RmyUxyqUJCoNaDePph/Be
    ERiQ4bSIgLi6Jo36m463xN8G/y0e9kiheNhyQz8qB6F4O6lcz8IKYq1TDVyeM5FYkWQy
    SJVw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796681683;
    s=strato-dkim-0003; d=iokpp.de;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=+uQmrLDSqifH0wjDN2MOfknZ18hGx5DDKYVfXgJyBgg=;
    b=pH6VLCP70262aYOxOq7KqYV1PQbSRjwV7por51foOuPtK3gVIqzpsolWIARfYx3HrG
    UYcbNuaYwwOxnBE/s5CA==
X-RZG-AUTH: ":LmkFe0i9dN8c2t4QQyGBB/NDXvjDB6pBSe9tgBDSDt0V0zNriHg+YfT0rGaTpIu+qOOHzSpF788TLKi6ad1ylsugSEqBqKw="
Received: from p200300c5872329e6326c119b3fd629b0.dip0.t-ipconnect.de
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id z831ad2B7MEhRc3
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 23:14:43 +0100 (CET)
Message-ID: <f682c96a05455bb2c223dc900af6cef4a90e4d77.camel@iokpp.de>
Subject: Re: [PATCH 1/2] scsi: ufs: core: Factor out TX EQTR preset
 measurement helper
From: Bean Huo <beanhuo@iokpp.de>
To: Po-Wen Kao <powenkao@google.com>, linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang
 <huangrandall@google.com>, Alim Akhtar <alim.akhtar@samsung.com>, Bart Van
 Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, Stanley Jhu
 <stanleyjhu@google.com>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
 <mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>, Peter Wang
 <peter.wang@mediatek.com>,  linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 23:14:42 +0100
In-Reply-To: <20261204114249.2115343-2-powenkao@google.com>
References: <20261204114249.2115343-1-powenkao@google.com>
	 <20261204114249.2115343-2-powenkao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: base64
User-Agent: Evolution 3.44.4-0ubuntu2.1 
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDE5OjQyICswODAwLCBQby1XZW4gS2FvIHdyb3RlOgo+ICtz
dGF0aWMgaW50IHVmc2hjZF9tZWFzdXJlX3R4X2VxdHJfZm9tKHN0cnVjdCB1ZnNfaGJhICpoYmEs
Cj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoCBzdHJ1Y3QgdWZzX3BhX2xheWVyX2F0dHIgKnB3cl9tb2RlLAo+
ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqAgc3RydWN0IHR4X2VxdHJfaXRlciAqaF9pdGVyLAo+ICvCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqAgc3RydWN0IHR4X2VxdHJfaXRlciAqZF9pdGVyKQo+ICt7Cj4gK8KgwqDCoMKgwqDC
oMKgdTggcHJlc2hvb3QgPSBoX2l0ZXItPmlzX3VwZGF0ZWQgPyBoX2l0ZXItPnByZXNob290IDog
ZF9pdGVyLQo+ID5wcmVzaG9vdDsKPiArwqDCoMKgwqDCoMKgwqB1OCBkZWVtcGhhc2lzID0gaF9p
dGVyLT5pc191cGRhdGVkID8gaF9pdGVyLT5kZWVtcGhhc2lzIDogZF9pdGVyLQo+ID5kZWVtcGhh
c2lzOwo+ICvCoMKgwqDCoMKgwqDCoHUzMiBnZWFyID0gcHdyX21vZGUtPmdlYXJfdHg7Cj4gK8Kg
wqDCoMKgwqDCoMKgaW50IHJldDsKPiArCj4gK8KgwqDCoMKgwqDCoMKgLyogU3RlcCAzIC0gQXBw
bHkgVFggRVFUUiBzZXR0aW5ncyAqLwo+ICvCoMKgwqDCoMKgwqDCoHJldCA9IHVmc2hjZF9hcHBs
eV90eF9lcXRyX3NldHRpbmdzKGhiYSwgcHdyX21vZGUsIGhfaXRlciwgZF9pdGVyKTsKPiArwqDC
oMKgwqDCoMKgwqBpZiAocmV0KSB7Cj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoGRl
dl9lcnIoaGJhLT5kZXYsICJGYWlsZWQgdG8gYXBwbHkgVFggRVFUUiBzZXR0aW5ncyAoUHJlU2hv
b3QKPiAldSwgRGVFbXBoYXNpcyAldSk6ICVkXG4iLAo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgcHJlc2hvb3QsIGRlZW1waGFzaXMsIHJldCk7Cj4gK8Kg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHJldHVybiByZXQ7Cj4gK8KgwqDCoMKgwqDCoMKg
fQo+ICsKPiArwqDCoMKgwqDCoMKgwqAvKiBTdGVwIDQgLSBUcmlnZ2VyIFVJQyBUWCBFUVRSICov
Cj4gK8KgwqDCoMKgwqDCoMKgcmV0ID0gdWZzaGNkX3VpY190eF9lcXRyKGhiYSwgZ2Vhcik7Cj4g
K8KgwqDCoMKgwqDCoMKgaWYgKHJldCkgewo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqBkZXZfZXJyKGhiYS0+ZGV2LCAiRmFpbGVkIHRvIHRyaWdnZXIgVUlDIFRYIEVRVFIgZm9yIHRh
cmdldAo+IGdlYXIgJXU6ICVkXG4iLAo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgZ2VhciwgcmV0KTsKPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgcmV0dXJuIHJldDsKPiArwqDCoMKgwqDCoMKgwqB9Cj4gKwo+ICvCoMKgwqDCoMKgwqDCoC8q
IFN0ZXAgNSAtIEdldCBGT00gKi8KwqAKU2luY2UgdGhlc2UgdGhyZWUgc3RlcHMgYXJlIG5vdyBt
b3ZlZCBpbnRvIHRoaXMgbmV3IGhlbHBlciwgSSB3b3VsZCBkcm9wICJTdGVwCk4iIGZyb20gdGhl
IGNvbW1lbnRzIGhlcmUgYW5kIGtlZXAgb25seToKCiAgICAgICAgICAvKiBBcHBseSBUWCBFUVRS
IHNldHRpbmdzICovCiAgICAgICAgICAvKiBUcmlnZ2VyIFVJQyBUWCBFUVRSICovCiAgICAgICAg
ICAvKiBHZXQgRk9NICovCgpLaW5kIHJlZ2FyZHMsCkJlYW4KICAgICAgICAKCg==


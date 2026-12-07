Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.164
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796680984;
	b=dxSmbpZXP7eqJKPAs7b1AcuI1GuDAPfYLMLliAdKC7NygFTQeYl42VqbzHhK6g5gvaKv
	 bVD9tzbMnMRtkjC6SdSIgxYRkTkkOkV+TCM0+og/n9w6nGu1onG1VIUtpnZ2c0qN0isyu
	 b5hackQjh5vqmHsyPIUmphHlUS4rn8z3Ve6vBXauwytzIYDL5GsBEIxNf48s1czDlqroe
	 WCZFdmQZZnvJJPf/uxtLTk6jGTV49HvjSEqnwcfjzRVL9QDg57GOx3WrZ/RwYMw51RBQT
	 VoqFeuncJvPFvjZOMtdqwlVKrPiFBNWiYm9tltAew36YeRo2ZrpEL0uXl2IqQIrNuKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680984;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=cdnzE71SiPgaIbSiz6zGWQsd3LZT4SHikHj7QAVgB5E=;
	b=LalpcRO7hFoleKJQB5jt1EZZnap2rs8NuMRfjDtaRcx0zONgxqjfftRchNCZ7TyN7+xK
	 nA7luzs9caIivcXN1NbxkclR7iCF129ZGHBcs6I5jsY9pKAYZxgm/MwF/J1eca+1Q8mn1
	 2y+1hxVOGksbcI7msW50xVVq6k/2gr4bX6zD8Ho+Svto8PKWpXVqA5BX/mo9rgRDd6byi
	 BemgwP0CQ2zf2ho7ND9quxgIFjYKGeVcoCMk09Uo6YLk2dT4QfnzJIEjSHctWloJUTgzZ
	 Cti7zUIIskCJVLSChIcwzVjohgEtuXnT0MIyHzZUHJAv7y/QdUkzkFADI6tGOUyBnUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iokpp.de;
	spf=none smtp.mailfrom=iokpp.de;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=BpPVINJv;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=bTG6rjq+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.164
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E9E606A339;
	Mon,  7 Dec 2026 22:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E9E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=iokpp.de
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=iokpp.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=iokpp.de header.i=@iokpp.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=BpPVINJv;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=bTG6rjq+
ARC-Seal: i=1; a=rsa-sha256; t=1796680935; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=LCLGA3lx12AmWB/pLur7PCbQNDtGdkGBAzcpZKj9YeFJg43tHTzd7kqvm1UPNFnjXL
    iLzVjzS3uIjWXmZ4/akwK5axX3q7Fgm20D4rsMHe4pRQaGrI5DjZJqza0mCcN6UKUqID
    PDvC2Ki9lRKRqRpa+W35QurX82wtboyIV1RwjkBdLH7/y86z739qXToTqBopH1fULvsd
    BharrTNtEoDdR3kbOBd375rjjbrFtmLH+GeKjvWJznBiBrOzL3AoOcU49PlpcSfkosNV
    jyMN7O/gHWPe/OAvNR/+skuN/6tsWJtbSq0Wz6U7kkHvNw5vTRGjjnv6SwQwbiOdo+C4
    zYHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796680935;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=cdnzE71SiPgaIbSiz6zGWQsd3LZT4SHikHj7QAVgB5E=;
    b=FPelMPPr6WLQ6FY/8WLs80hGAXDuptDUpMRvUMsuiLTsN3XOtw96rikQKLEAb7eqCv
    /53BwxWVK1GN1TNYnY6zHKPB9jDtrNwRfF8pkErsFg/Dbk1Ygh5p1RO9PgsKJTL61XI2
    m68S6vNY1Y8CALWhXljqtFkDEchbbLPvQXFflqz15ppW60cKrnAitxNyUftx7gU60BQz
    CGD/0OwKo95bwgJWWqtQbYwfXDdiAQRtTGTFhRod36l/YqxxS7gnpt5/k3FcZEMws36b
    soMr2Xw7rRUzNjgpL8LIacZqjTKbelCCnshPcwpj28B3bFZzCNeBMFTJZy2Oeb2hFqkk
    arqg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796680935;
    s=strato-dkim-0002; d=iokpp.de;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=cdnzE71SiPgaIbSiz6zGWQsd3LZT4SHikHj7QAVgB5E=;
    b=BpPVINJvH0yNyzm/3NNhmuOlHPgp2IXPxzp609r0yBtz6AzJzfE0Yp/TSpYE6W3VHT
    n6JY5F7MzAbK67aGD3WJ3ohzlPRpY8A17yXaJJi23FtliOA+kgzisuVmfTXwHEozgj/W
    c4WxDEPzKqGuVeCR24VeBlDhHx+Z5JPU9CfLgImLZ6Gmukt0JkfhLVlHxLNXNP6iM/DO
    iM6xwsV7/iz0EKYlA1TY76WaTxPV8aVPEVOr1vurdkABg9+xdd5qw4ywjfG92qe1KkOL
    OmWYZc/cnN/gj6/vf8XFpTcjZOxsFUAo37KEJH+RLBcaCoIa3yCSrf2G0i3caR8yW+Xn
    GzgA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796680935;
    s=strato-dkim-0003; d=iokpp.de;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=cdnzE71SiPgaIbSiz6zGWQsd3LZT4SHikHj7QAVgB5E=;
    b=bTG6rjq+oCT0FCIg/tZTY+vcltdB5UVVc8TfXdJEg29LJCiVq5Xc21pXe6muNnWlcF
    Vej9eoYFuPd8SUZjMaDg==
X-RZG-AUTH: ":LmkFe0i9dN8c2t4QQyGBB/NDXvjDB6pBSe9tgBDSDt0V0zNriHg+YfT0rGaTpIu+qOOHzSpF788TLKi6ad1ylsugSEqBqKw="
Received: from p200300c5872329e6326c119b3fd629b0.dip0.t-ipconnect.de
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id z831ad2B7M2ERad
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 23:02:14 +0100 (CET)
Message-ID: <0c0dcc8f8808ef7796c9ede916c71acc59f116c2.camel@iokpp.de>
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
Date: Mon, 07 Dec 2026 23:02:14 +0100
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

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDE5OjQyICswODAwLCBQby1XZW4gS2FvIHdyb3RlOgo+IC3C
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgLyogU3RlcCA0IC0g
VHJpZ2dlciBVSUMgVFggRVFUUiAqLwo+IC3CoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgcmV0ID0gdWZzaGNkX3VpY190eF9lcXRyKGhiYSwgZ2Vhcik7Cj4gLcKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBpZiAocmV0KSB7Cj4g
LcKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgZGV2X2VycihoYmEtPmRldiwgIkZhaWxlZCB0byB0cmlnZ2VyIFVJQyBUWAo+IEVRVFIg
Zm9yIHRhcmdldCBnZWFyICV1OiAlZFxuIiwKPiAtwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgZ2Vhciwg
cmV0KTsKPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHJl
dCA9IHVmc2hjZF9tZWFzdXJlX3R4X2VxdHJfZm9tKGhiYSwgcHdyX21vZGUsIAoKCkNvdWxkIHlv
dSBwbGVhc2Uga2VlcCB0aGUgc3RlcCBudW1iZXJzIGhlcmU6IAoKIC8qIFN0ZXBzIDMtNTogYXBw
bHkgc2V0dGluZ3MsIHRyaWdnZXIgVUlDIFRYIEVRVFIsIGdldCBGT00gKi8KICByZXQgPSB1ZnNo
Y2RfbWVhc3VyZV90eF9lcXRyX2ZvbShoYmEsIHB3cl9tb2RlLCBtZWFzX2xvb3BzLAoKCktpbmQg
cmVnYXJkcywgCkJlYW4K


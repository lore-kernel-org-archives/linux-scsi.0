Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795966081;
	b=WTOhCPRSpY3wL0wYQVaN6zZAuFMXGFBa3sq+4AnV+zQdiXXaIZA00mXxDicPnahlns5j
	 FweUkNOqN+GovhO4d8hdzwUoqLLOYCP+4bzboUfDxl4Xi9grOpGK5vEO+g1iayfa+CK+5
	 sQYNWtyMIn1oR58Bs5P+W+i2ubLsP+11BwtzIRwGnF90UbNTnD+DaBLZLYoLMO3IcklsX
	 V63o8GcLAkXxtFcdjUfhL0lXZpw8N9Ja8n8WKrcyEMEGA9pu44Sf6tM2M0zc/wpOfZDsX
	 gIHMHFgVeVm66klexn7YNXqzZM6lhyjh5hswrylPTJJkcvSlFvryxioP/PVgzw0QH5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966081;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=XU3f8iOzysWsUXprwUt22rCfRKOt8VzIxFdJ24lS6Ew=;
	b=BuucgabD9/UIb9Pib4R3Q8qbbV6F8byG+D62XWenGOOaSsuNVp92/ArAqt+de/eCJ+xK
	 5SZ9U3dmM1RtkMr72qFYP4DV4KUngewI5arR0dBXFdUKeIobIkMrLj1D0/v6lVbfcfasX
	 E0YqThJPIU9h2Y5zESuJ508RXNfYT4O62M4adzaxDSqHhbgGyaE4Q4769cng+YpQYl1q5
	 0lHc0h5j26Olr4axgkyn33LcyoyklmMKQvVhYpXuONLdAIy4gM9RNb8XMx+vhkBR4oajU
	 Yun8r3vR0PCDS/z8o31FCcgg/mzQYbdGz8suL+X1YYKYiqJlQTaJw/GuMEuQfZ1mlfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iokpp.de;
	spf=none smtp.mailfrom=iokpp.de;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b="HZ2z/86+";
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=7CEC7xL5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.51
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B264B606A31C;
	Sun, 29 Nov 2026 15:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B264B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=iokpp.de
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=iokpp.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=iokpp.de header.i=@iokpp.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=HZ2z/86+;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=7CEC7xL5
ARC-Seal: i=1; a=rsa-sha256; t=1795966071; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=i9BEDRoxzoRq2w5p5MqFXq9+YYHA0SChpWVxBgTfrhrd5WAfjY/JxZP2cXIGE++G7K
    nXIzr5Pd2rfiHAHoTqErZb3sExZfI6OHuqWaACmUK5O+YVkX3rySjI0/IM1HEEM3rv9v
    i3kevx37PDqKIuBjxQG3EuikS2GQPmjIVNf0dzHpKK+6Ew2lcynKUhfs4Q92p1eDDBDC
    ecgStwXLPvklNFFfoGhZRGIXYOiciCm2QsRdKj4G0DEjbtmm3H2ktuveT81h015pMxJq
    kT9EvUCw5SgPQYJnL2Gx2+jJgpLfMnIuTqosFhh5Gz2v7SkywCa5CUKf+NFmV3VVX0gs
    wlPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795966071;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=XU3f8iOzysWsUXprwUt22rCfRKOt8VzIxFdJ24lS6Ew=;
    b=d3+Y6Ac6mqB10V51b3OWOAQyqLzdJH4ymURsjAyXYl3KxU92U+Vw7vMb7jJUMwk17P
    LYTKd6mzGTqhvZC3Aud5MOWiePJtHAC84U3jbgD42CpsZn5owTR0B1rB+Ur5kidcb/IT
    uDQYSUdCxVq30uAWvvsAUbOwa0G8VwJWHQmx0u4tnRv+tjr09k2sRt6Cnbs7w6+Xwb4W
    vwo8mD0z1lx/tO6OMJDB1T+Ocrl9PJOzSgMcV/9+G0v9ci31t6yT3aGHWY1CesaQJRV/
    lln3E5kzHdEIOynTZPSs5llf1FfE+HYq8F8RbaouNsgJ+1AnJwJsStx3Fl7UAnaHJyXP
    E97A==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795966071;
    s=strato-dkim-0002; d=iokpp.de;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=XU3f8iOzysWsUXprwUt22rCfRKOt8VzIxFdJ24lS6Ew=;
    b=HZ2z/86+QDJeHbhl1iqDbhAQzhOc4LUtsLwN0hoFZ6ua5FaW1Pks8woNux5Ic1cB3r
    SICxmJHsMZxpRh/QjbkMOH6Ay9LwqI+3iLIjyezo1s4f9Lkdf1OYh0Q/ZzxUocPLqZQi
    gHcEsxhXR0UAynUipYDQKCLxNLqRhwO/hGXCarssxiw6I5LH/FFqUvn5MU2TsrkC8d+6
    0/iINkJDMxWjqXDJDCukZfVPpfoConQGTOnj06rfULbnpXtALaqgHKXcDLQQFX1HPAwA
    wTndJaeCaADpxi2sKFSlaO0nQGKfzQ7H0945d7nKDqCsKHHhsP+B6DKROUhDVfEx46p2
    ffCw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795966071;
    s=strato-dkim-0003; d=iokpp.de;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=XU3f8iOzysWsUXprwUt22rCfRKOt8VzIxFdJ24lS6Ew=;
    b=7CEC7xL5fVVH1+3tYOT21+1SKsToA4zvCRMmcdpm/L73fyoBaOIArkBO3YGeXAycdd
    lz2Wr8B9pAL+0XvzN7Cg==
X-RZG-AUTH: ":LmkFe0i9dN8c2t4QQyGBB/NDXvjDB6pBSe9tgBDSDt0V0zNriHg+YfT0rGaTpIu+9eCHmigQuM+juEbrXLGxyhferS2svA=="
Received: from p200300c587232985d0c4906305d09042.dip0.t-ipconnect.de
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id z831ad2ATFRpmhn
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sun, 29 Nov 2026 16:27:51 +0100 (CET)
Message-ID: <a5554c2cc7998cf2e4b4da2115d5c8d059e6b11c.camel@iokpp.de>
Subject: Re: [PATCH v2] scsi: ufs: core: disable exception work before
 removing hwmon
From: Bean Huo <beanhuo@iokpp.de>
To: Yaohan Li <shunsheng1218@gmail.com>, "Martin K . Petersen"
 <mkp@kernel.org>,  "James E . J . Bottomley"
 <James.Bottomley@HansenPartnership.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche
 <bvanassche@acm.org>,  Bean Huo <beanhuo@micron.com>, Stanley Jhu
 <stanleyjhu@google.com>, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Date: Sun, 29 Nov 2026 16:27:50 +0100
In-Reply-To: <20261127072503.3922964-1-shunsheng1218@gmail.com>
References: <20261126111400.2828356-1-shunsheng1218@gmail.com>
	 <20261127072503.3922964-1-shunsheng1218@gmail.com>
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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


Reviewed-by: Bean Huo <beanhuo@micron.com>

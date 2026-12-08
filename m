Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796696897;
	b=SK/FYEfOFeJ/CJhJH9ddDyvTY/VzSRFSvoaqNEQYqOM1F3kevHabRZyUXu/6W3/xhPyc
	 iIhWy0ygwy5VV4kf0Cq6krnFxLwoJe2Oklgj02zHwvB3JFhkJv0Psf+rBJyyB8/7pes6R
	 x9XKrenS7HsDgADaqK3Qs3Zzsy2yyKoTenHz5EZMw84TIjm89OgYjKOFfhihD3sCRXgFB
	 c8mKaHfQB5ylELv7ao+yD04Q8xdsc3nNRp+QRzTEM0w/gEBAZp6oZdMElSVH0jQ4bCIYU
	 IpwRacGSkjOVr0VO44v1N+JYYzPkOVfe2AIsF7ScprnL71A5H++ze+HLdZM0c3FMBSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=BD8dsY0kXJjb/I0ew0hAVC/n4P7J/2mD05QYFtr7+Ek=;
	b=a7WxG3URQM4bKS+/dFYEHQ968rW9AeUgargHwozaO02zpl9nqWJGSPoSPzHiJo2zwDUD
	 /tsGmNkk38WHC2NOwUxgWuzsE9IfrTlBDu82zVhmKN7Jvl7gnIXosYYphIvvnf2k0PhgW
	 bAOOjF2AjFym6JN8v0c5yPN4GEUyrP/ysgy4Y8vW55HwwUukut410VH22e6aXENQZ1dMj
	 GtecwcdZ+NFQS9FkdY0VJbr4UAUcfImE7sLuQhm5EJITYbVDkL0VMzfuecahphk4GYzAg
	 qQbAPZ9hA3QW5BYVO/BWm4JDRbeBD841kcQq/AOChm9ql9hcDnOjVNtbA/w79F3OmUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZwVyH4bN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E1E606A32D
	for <linux-scsi@vger.kernel.org>; Tue,  8 Dec 2026 02:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04E1E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZwVyH4bN
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so4018a12.1
        for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 18:28:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796696895; cv=none;
        d=google.com; s=arc-20260327;
        b=nAQaS94IyyLJdrg/+SqDiKNsrAoiHpU2vfWSQp5IgCSvg6tWbDTkBfq/OcqXxKldMf
         y8+wFMuAmSy5IGqdQFsrI0ffIzYZP/Td2/pxCkGcp9kIXenf9zdL6rGm0Hx2SIBQY34r
         ejq7+GUE6FOxHHkM824ha7XOcw5c9hxrLJEjAGTfTmo7m2bcZrriYZfRdxPcMIkMTJVV
         Z5gAQoFZz1JpikAv7ItNpBZlPoKZhyKAMTti9OwkpdrmwPEi6IokvZicTzkUKlGs0Jux
         TFzIWwQf+zAA407lUmy9S7xv5MNdgCC9D24O7nHe1e5xSz0ZROD+3Nu8Nqfocakmp2fF
         Sv7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BD8dsY0kXJjb/I0ew0hAVC/n4P7J/2mD05QYFtr7+Ek=;
        fh=YbsxfROheFboRe/UKQCmcCtd9+frR78jTtx1u6iJ3Tk=;
        b=ny1K1FcGqPR6N7IurIQEMqp9aTFh8pQ6a0jDFhqeIpq3eikDYVqvkhKRH4rrgKnwK7
         V8z/vndxf6iAbiX6pYDJZH4t5trz2BoTBxnjJk9oSR4AexrYEDVZxnzwWbWnBYu14kQu
         4jqSbN85l1qjTm9f4Y7AuagaSQ6SJcEFtczSJNn1vJabcFXFNRKB1JmHdmXO0zI30O2r
         TZE8I8ppw0w3nqQEI8Kna90xlHaEcrG00zrjgMLfOb8+LML6Bx6UNRCI93UxCQ4pNai1
         Mnu/eHT+q67icoAatjissdbBafOX91g1c4/THoHblEzTvOU0IKU/Z89Q31oI6AK/bdYW
         WMtA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796696895; x=1797301695; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BD8dsY0kXJjb/I0ew0hAVC/n4P7J/2mD05QYFtr7+Ek=;
        b=ZwVyH4bN2LMEMhCNuUv4YNNGtjHtVlvCSuFnskaa0JAoH5IZGklKFumjAeHBVSaVcS
         jdMWkDuHejtD78Lb2J5LqC6EsoNEYJh2H0TOBCV0HYL/187m4293UX1gNBQjmBeoRkn+
         sEtHniw3RGSSPu2OzENL5Clh7SJ/KivvtiR299uTKWyPqiIH2dzojKDtqksCX6yzu9Uc
         I1xL0JHfqZXwrexCkHW3+7KlJVUocsMOawnMGtPAJaQ48tvjbpYSlrIrgV5dpXQdR2dJ
         1sHUinzaBxBQvx/lxhpdHBZkPmM+P3Jto2SfUWoxffmRZL7O6gc1QmW1rIuMbini/jdp
         zPGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696895; x=1797301695;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BD8dsY0kXJjb/I0ew0hAVC/n4P7J/2mD05QYFtr7+Ek=;
        b=uXSQSqZ9vgRv2XumGRenBAkYdTrYiFM+hk73Lb/CAs8rHrYSkKIs6P7+tckelUOJNP
         19aCRxrWTfc0F0dk8MxDLQkiHt+tZOMWcKHMnVSfG0NjCs9W8rkief/YJlIOseCnxf87
         t20hn181nyYHGemm65vC1G1z+WdwfaD+b+kHmoTSEue8n28GfZHSr9vZDFB9Qm6BR05J
         KqZjn5GJx8DAcIfAfSdbWtb/HJIdCsjObacN1tqRMBlI5ZMGwU7GfM/cyWBsob2tefFS
         SqPWyEICo/PCi7Entnkva672pqGUoaGsb4rh3Ud/hulpQHFFl9Z21FT/HDxZ66q4fQin
         2hVQ==
X-Gm-Message-State: AB4q+uGFXMNpjwEmNpYR8guQx8Z2BIbh4gKBnKue+qOWt2tl3DkavkgY
	+WhBxoDXrVHpaA5Qi/6cGU5ZM/Jkr0aHiLBqGhfEGLWY/En1mcE4S5h+avfDXT0hLk6OXx6LISo
	BUbHeaKd3gfDEHe8FxhNEWbAaUd8HxYsimhMU9G+6
X-Gm-Gg: AZFdTZcdN1ru0Dn3mOtnd+FmFuUq70sn7H+MD8DjrLaFXczzRg0MMaqclbnnkTQisQS
	GpQvgdT4VQf366sMicZ9GKTxf0QtmhuIZOUixtScqgjM5gENhXRC6UVQrqywLocknnKE2Mok4ki
	HBND6jKgNxqSGDG8yRxvtMojmLhq9LUjXDrJjniihNyxM7rGtZF/CFnn5Oa6baAMRPSYdu3VhuO
	WaHHiUu2U2CdVW1dyXVOMn6q6Uq1OV6cnOxzErUSVtVolllI9ENgtKDGXiCtcvTga2LBsSGFwum
	BiXV8p/y+8K/ZlvISVltu3/pTsUhtOQaI7TWy4sdPHisf2MNSvkRZ5Zu29LOrripZK3Z0tVlFXO
	sSALMooqaIFvQTeK0Rlqcch0yNHe+XkUjvp/e
X-Received: by 2002:aa7:c693:0:b0:6bc:c231:f8e1 with SMTP id
 4fb4d7f45d1cf-6bd6e115e76mr19245a12.22.1796696894942; Mon, 07 Dec 2026
 18:28:14 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204114249.2115343-1-powenkao@google.com> <20261204114249.2115343-3-powenkao@google.com>
 <e8aa089030931b5678cbae3790b19db603c12a04.camel@iokpp.de>
In-Reply-To: <e8aa089030931b5678cbae3790b19db603c12a04.camel@iokpp.de>
From: Brian Kao <powenkao@google.com>
Date: Tue, 8 Dec 2026 10:28:03 +0800
X-Gm-Features: Aa3M54r28l6JfXp69HSNUdaJICh9au6CXpd1V0qXt91vMZHacl9p-opPZE594Rk
Message-ID: <CA+=0d2ZBOQG9j_+xbabU8ir2zsg+4JAU-9X3s1saEJQ+3akj-g@mail.gmail.com>
Subject: Re: [PATCH 2/2] scsi: ufs: core: Support multi-run FOM averaging
 during TX EQTR
To: Bean Huo <beanhuo@iokpp.de>
Cc: linux-scsi@vger.kernel.org, Konstantin Vyshetsky <vkon@google.com>, 
	Randall Huang <huangrandall@google.com>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>, 
	Peter Wang <peter.wang@mediatek.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 6:32=E2=80=AFAM Bean Huo <beanhuo@iokpp.de> wrote:
> should Pre-Coding be enabled if RX_FOM[7] is set in any run?

Good point! enabling pre-coding unnecessarily is much less harmful than
missing it. Will switch to that in v2.

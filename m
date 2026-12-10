Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945593;
	b=Mm3JVxPBqoWGVkYEM5KfkpwQWGEddidgqssvMwcc+a6SOG9W0sAl/BAfXsZu3KD9NoRl
	 764OGGu0Y44GeYtP1IhMJ+yLVtch27eBzSkvtglLK3W/ioo4ogrqp1HuvmcFWVV3xDMDq
	 hF9PFNvZEQUfRx3iCWszjkJOLkugzt1Gkc+L75PrwzA5PaBA3bcluyGWwNhMczCesBY7R
	 NAfPhRQ7wzGni9yw/LPg+POwqcvXIxQ91U2fmfgoSibS4fejunVU0z34xUM5xZaIuxzRo
	 rV4NYNWvuqTrjdiRMNJux/wrF3yzOGmsiqul5dzVPgLmRgYA55Iah4a5+i7q4hxCdsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:X-Rvlab-Draft:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=TK6FJNaKnDMNq+kHUuJ5XH1e+Y5U2O4Oho45x7m8Qv4=;
	b=yxVH1NhY/7+UIxX4QMETq2zDcezO+Xx/2U8lxmJgQs+dlTcbPBKCBSr91pPr9ThSKguP
	 nLaKtesPQiSwrM07iBJqe2DqiVNbARov7ohq3gEqV3QXo/DAXtKc2ZkZMt2yts7KAWjDc
	 RTvHc1lf2/KWzfRrA8mYuQvK1E/hdgHW4q+E543L5fM+kENm/9Zn+i4AvkZOyH4mwG/NA
	 0QEGfUmBuptbcpx0zx9jReb5peG3dRZBAaX6bnsjOsOAGJTZgV/GRnF0DwTPJHCyPX9rP
	 Ewf9EHmx25X6Q6VGjlHwNF9Wj0Xh5YcujqsfObXVQwCPZxvJPn0jotK2zJL/XFMdlYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KTDon32E;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FCD606A33F
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 23:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69FCD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KTDon32E
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso395135ad.0
        for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796945592; x=1797550392; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TK6FJNaKnDMNq+kHUuJ5XH1e+Y5U2O4Oho45x7m8Qv4=;
        b=KTDon32Ex8iT+/TbmZWSHwY4lZ47u3nlM2G+y4hgSUwc1BMVR5x5BPcLILBXj3eCyX
         LjZkRD/KWZHw29I1A+PdV+dIoVdB3u8dspURsUEhjGxW+2DV/tAPQkm1zIJQkTYEYyNX
         1tKLYXVCXRtiSUhasFdWkGsdoeNhW4FrPaFKbgio42DIN4YXbxIncx39LvIlNlQbgwmA
         qsJgVqrrlwJuPoCtCKHhhswodXHmE16slRzs9SzEEWVpyK5DgB6DEeVnDZAGChLMTig7
         P/u+hZGk+GP70MXbFyVPpRJghIGXz6Aw3AoV1I9EhNAsIUsed6Prz4PFTi8hF5ggiV6V
         hk7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796945592; x=1797550392;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TK6FJNaKnDMNq+kHUuJ5XH1e+Y5U2O4Oho45x7m8Qv4=;
        b=s1oWbTQUyj6E4xiu55V2GgF4Gz/k/ncCsQNXKf4w/AG0jeRelRqlp+KiAAYnvMJMv9
         ad07ARFO/Ms2Jvh5SgJZu9nDtl4YzngKYJXHDzu55ORPz/iR2Hs6c7ZkqgQrbx6wWEOs
         9Xh5uoTQHQs/tsiIVs0MBrTu6TjLLErxVXkNJtX6dkmbzvPNGM+RUf5MlmoyK7tNKzF5
         rVpYR3PNYCWrzZ3E/AuH3SMcGxp3rML+7DKzloWM2OPbpBtNQCRR1Fc9C43MJO2C+Lbh
         Kp4X3pnEM+Pzs9gxp/ltLprXeIDVsRB5o5gzMahD7Usuw3qDpE8Dcy3rXJWq4ClYjS1N
         c/KQ==
X-Forwarded-Encrypted: i=1; AL+hErEJesmCzrE5uSpWcTZyenmB/xDMqvYD1C5BiyelVWYU/e4n5GyYig1ZajXAgoYMye1CPiR7HDfSOxdG@vger.kernel.org
X-Gm-Message-State: AB4q+uHmcrWNs7WbUrzx4vVbB1qRY6CNpav1lbmGqXVwFbzmfSJmh/+v
	mnGa83cP82J+m+8SIl+sSWNoJbHyQNo1TTMGDBMElSa5cKHI2K57pTDL/HeM4JZHmFs=
X-Gm-Gg: AZFdTZdIiHb65Wk/8hAqYihUCHWkE8sqxeMJiMif0UGmaT71S4bLz74gCU8FJR/glVw
	0o2RJ3u1S2vEOIgndni32Fr0+k+Ygt6FGHeuHf55+lo29j0z7HQkIKfBFhrKWCyOJ1iqDfNQAhq
	H2GEHUCYl6r/1R2Uzc+5+oMT0wI4Id8yGSO6ne05liNAz8y+vASdCh6KRol6kkCJiEfDGE+YKMA
	yy3UmgLADL1lN3tnC3GamViJdGpkLJ016diNqPqdctKlqYIsW++QM0huTYoJ5tDM0Ek4cG/J3Dq
	mQ+GQ4mg4s234f9qghu3l3/MNn3QtfkYHuvpH+N7XDtb4OKV7PuRGgILdis2jyoS43w3NNgh+Ia
	iV1MPHOyd4o7d813IyrTzDJFFcd7G3Iazn3CrY0NqVaBf7hI+HZYb5bXhFQu/lpZxiiqhH0Ql57
	iDxNUU8up+//KOk4NL3v3gQ57136CB7aRwTrLbQX6ElDyT/31a5N+oA8bS8zsxAaSI+epD9fbe+
	rORBCTkygNPLsMfVaGC72qG9sg9hF0kF0ccoSrPy9jssNbwxgG1V13u0Adu7/o5PzLTceLdTgbg
	+lZ2DlLStS9izO0rk0QHbnVMBA==
X-Received: by 2002:a17:903:3504:b0:2e9:95b9:4bcb with SMTP id d9443c01a7336-2f47d36a88dmr4079415ad.14.1796945591773;
        Thu, 10 Dec 2026 15:33:11 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f47d9b8413sm2766425ad.75.2026.12.10.15.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:33:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Yixun Lan <dlan@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Avri Altman <avri.altman@sandisk.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Jennifer Berringer <jberring@redhat.com>,
	Trevor Gamblin <tgamblin@baylibre.com>,
	linux-scsi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yixun Lan <dlan@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v11 0/2] Add UFS Host driver support for SpacemiT K3 SoC
In-Reply-To: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
References: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
X-Rvlab-Draft: True
Date: Thu, 10 Dec 2026 15:33:10 -0800
Message-ID: <7hecbon22x.fsf@baylibre.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Yixun Lan <dlan@kernel.org> writes:

[...]

> The DTS patch has been set in this series [2], Please grab and apply
> if want to test.

[...]

> Link: https://patch.msgid.link/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org [2]

Tested this series with the v6 DTS patch [2] on a K3 Pico-ITX: the
controller probes, the link comes up at HS-Gear 3 x2, and reads work
fine (~550 MiB/s).

Tested-by: Kevin Hilman <khilman@baylibre.com>

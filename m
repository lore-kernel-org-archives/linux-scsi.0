Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796791880;
	b=XNe77aqZHdix1kqdFODqd7RuR+Fw97eJv1S5GeyB7Gn90TSSSKEtuWMXtBUjyQsCtjUb
	 MFwLlc9A5wl721oxcKZ74btEjZywF1N/Hb/bndm2nRdIHxGwbEm3kf0qQ0V03SLJ7cqGZ
	 akprs6Vi4wmsMzYUQ7hTyckZNol3tOOzXSzM48MIn9/SFrEX7opGerqCk0GntEgdhfiTS
	 mNg4MEkSo01Ch4phJscmFYdH9JJR1wTNCHc+UsdiLivHTNP3rh7FHNdwYggq5j5wSqIBT
	 7PL7VLJiiV5zmkGgavz4rIuqYC1DdauT3AnqpRIibKWY1U/QYkcH7+zT63UV4j8JH0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=S/Nir0zwjr+wCLzzQ5Uce6CbDIDyDgA9RHmIbmJWNTU=;
	b=y2F+nbwLXWkvUTv1RigeX1w22ioxxS201sgz9sf8+CfBcIV9ievmo0rPsz4s0ZaO8ZmP
	 TyXZTvhMzMR5g/Wc0SRs64xKFoj9dNg7LDHGDnZ+haJewf7lVigu+MTsan+6R6fGV5zKy
	 mUoEdx+sq3Mrvu0wYAlLhLU8FXH6QKyiE+hYwwp9u3SBYUFS6qtIL9NqnBM/Ax9nfl+/M
	 zwMorFxjnDqkQNwO1nG3wEcazCVH91WlZZNqt59fm/e9LQ2I3zH9DOeoZf70AzcdphhoE
	 KI8CkRHKojQ/cXzkJOfPPoGgHLJHad2rndhlbyfMrqHGUcreb4D2T9sXTk+GfbelFXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dIEUHY5R;
	arc=fail smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB64606A320
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 04:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB64606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dIEUHY5R
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so6965a12.0
        for <linux-scsi@vger.kernel.org>; Tue, 08 Dec 2026 20:51:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796791878; cv=none;
        d=google.com; s=arc-20260327;
        b=CNgcD0+AoN7mNgx4JdccL+Ppus8ku1FkM50RMmwt8FiIgoCfsn8xl+QNYR2/cTeAJp
         67olv8atwwacsjuvrsOI+3YSt2lZBOGJmwDgbGx6eWIAPddCyMnTLQ8RMh0dVuSHtiPH
         w33DcRNCO5btG7P1s9dhfF/MkGGMKhpnRPufl30oo8R+jqY6Tmf0jqbQas+OFiR7jLL8
         SXO+r3NwHaGleh2OWeQAP+ZgI4d1Qq1O4hUTlksghy6gyxnn6Iz1WgVDmy0RLERrh+EB
         JVpIMiHwLIKs6HD9o3y9fQrImY+6WfAi8wdnHz6XJsdWKbQeF1PR9cllGZ/CFepv0cXh
         ycXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=S/Nir0zwjr+wCLzzQ5Uce6CbDIDyDgA9RHmIbmJWNTU=;
        fh=QE2ti/sVeaw9S7P8IXP0LzeHV1t81G5EftGo/pRcTek=;
        b=Vuq8Ioa3Fbt+SCNGl/QGWebxlRQH7g085ckVK9vtqFr+pTIBqmxWPuunjw6/+nM/pl
         4/j1XDiMgAdpKFqB6e7BeUvguWJH9KyaAzZ903Nijxb6i0umqMR3S24L0O5xvXfU03/4
         GQwKwq5lmmTWIEzVyB6CjTSoSW8tgPqwogWyy3POMwkWydmHaYf0COdq2o6tns/8EP18
         wcxAbeaoWBYHoyv9QDF+T+QbIBymdIlpWRu8BXGMRQG7ktF3fYFegtXpILKrN8FyEtrJ
         SgvXPjpnQM6p7P/Ch/OOm1FK1nxuCORzUrontvdfaUk9cmc5zEFjmtAJWTbasmV8Ykkp
         XtsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796791878; x=1797396678; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S/Nir0zwjr+wCLzzQ5Uce6CbDIDyDgA9RHmIbmJWNTU=;
        b=dIEUHY5ROu5reug6DEPTiEg9s3CxCDPUjk0KI04pB/GGUVTp28nJpnwDXAkwldFTHy
         Lt/oC5sDoRqKlgDLro08NvE1sSohOUpUMLDMxrh03tKKh790X2pCac3p759xFvw35nXP
         +kRjxMO9Upy0T9+N7biHJnEgOd2PkCNcbftwMhrp6S7D0owfp1mg4OkavuJ0oXGIyLZ0
         IHO9ytcQTpzVkF+h78MapF4J8vE9Sbr95TMj6oGORXDjOwo1IZ9u/iw01LbNHhnNTaPq
         9TrUsN5mKqOPa0IRNdHT4Go5i1BBHPbDdW3c6B2yUq1j0Rh/1P5hgfgNASmAzKWUHqlO
         vYtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791878; x=1797396678;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S/Nir0zwjr+wCLzzQ5Uce6CbDIDyDgA9RHmIbmJWNTU=;
        b=SjnaKlxJH3QYSQhVXXExkF8YGudMdwwhGeGCQ0/NMvlTA23K82w828rkTjElK9JIfH
         gjEgR0ZW9Nxj388U4eMepWBsbY7FnBTiP0MsTarPNYwa2zZw4ceb9eXlp1juANi9/HS8
         Hx/EzvpXCK+rBHZ6kJOYg4wlkclYNuHrPyWKxq+50a8WilRz/oWNhZ1ifqii4gPQEJLf
         c9noFraNZyGdWT7BG9kDu+E34b8XO7oJZ3IM+1Bu4ey5WLd1zYt+iP6yp1xXy7SfrDme
         5hw06R5MsW4sYPiD6L7wT2/WBXkEItanzWCPs4hw0FrTi6sqGVHiNOfTmOP6+HPY6AFY
         bk/g==
X-Gm-Message-State: AB4q+uGuPI9msJaVWoSWf+NqhZDtgzdNMyk8mq7A/xDAsGfG0f41loIo
	m9rKmgfnXkeMLJkrKqkzoKhPssWJSpnsZinh53hwSIv7ex0danEaTuSRR0Qg22K1XBjcWM1W/fS
	rJGdXwmTBYEh9wG/DJqiQ0aIa2utFnRb+J5zsh/II
X-Gm-Gg: AZFdTZc/jddEDEH6jiToMbsNqqa1LLMrAZaopIKiR/PW2Z6ugONwJ8w66rDcG20U4Gk
	uacIFunHlCCv6BapPuzM33940fQ0xN+OHiMsMeB0KqN/0R2PmEpiF9+OrJuksIsAnDEQPqiPDMK
	+qilftuC6rDmGAI8J5HXTAL1h0ha/ah87RLktwiW7n6RIl8buP+MXF84EuZ5ZOFSApgDXDFDecP
	hvVkITCDgyhz5+VRHQkZWzgtSUYunpxgYHaCiFAF2XOD/kKtlm715kuL5XC8Ci0fXqArIYnyqvA
	WG2th1uIWJPFjV9C+tBW+isgUfYaK7HFLclH8Qw+pW3rW4JyUcoYGJgSAjGnaYk3fnmcgcUhjuP
	OE81FwRCPKaIm39+6r7J4tkBO/Y6yLawqbLxI1hM0uS04fsrUSkDFtAjhqoeNV9egMV46OdWx0t
	KI71r1Wt1WaMWZ
X-Received: by 2002:a05:6402:2043:b0:6bc:c261:4c82 with SMTP id
 4fb4d7f45d1cf-6beed1b0d9cmr18578a12.30.1796791878230; Tue, 08 Dec 2026
 20:51:18 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208023330.1546554-1-powenkao@google.com> <20261208023330.1546554-3-powenkao@google.com>
 <6565d02dd1d74f52cdc40a532f7f6a984963a28b.camel@mediatek.com>
In-Reply-To: <6565d02dd1d74f52cdc40a532f7f6a984963a28b.camel@mediatek.com>
From: Brian Kao <powenkao@google.com>
Date: Wed, 9 Dec 2026 12:51:06 +0800
X-Gm-Features: Aa3M54pRXivMPztkUfr-Ex6Em5TQuZTNlz-jJr3cBmsCkfioz3QIoYhxopaMlVc
Message-ID: <CA+=0d2ZvVK1k9q_GSqC3QMMAfHFGx8ZuQeEuHkpAKXe4XXE90g@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] scsi: ufs: core: Support multi-run FOM averaging
 during TX EQTR
To: Peter Wang <peter.wang@mediatek.com>
Cc: linux-scsi@vger.kernel.org, Konstantin Vyshetsky <vkon@google.com>, 
	Randall Huang <huangrandall@google.com>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, Bean Huo <beanhuo@iokpp.de>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Peter,

On Tue, 2026-12-08 at 14:28 +0800, Peter Wang wrote:
> Could add kernel-doc for these two function like the others in
> this file?

Will add kernel-doc for both in v3.

> Is it required to re-apply the TX EQTR settings on every run?
> If not, could apply them once before the loop and only repeat
> the trigger and RX_FOM read?

Keeping ufshcd_apply_tx_eqtr_settings() inside the loop avoids assuming
all host controllers and vendor preserve EQTR settings across runs.
Profiling on HS-G6 hardware at txeq_meas_loops=20 shows step 3 is ~5%
of loop time so the overhead is small. Keeping step 3 in the loop for v3.

Thanks,
Brian

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336397;
	b=rvZQ64bFJj5I3hUL5hPNIgeBMk8AIiTmgmAfF0ueagPgxszq7YcRaQprOD0Ro2jIcmno
	 zy72w7n5k4Ce3VYBtAhASjgqP0u30k2qmmjcLoamLWPzNUqWOeBwlmbShdZjfilwlssMb
	 KLMVOiK4Jn5dvAYu0+75gSGgE3ecCPFI4WQkp+5VbMNE8jh14xn4IPZ+9G2IkweN3gmp3
	 8rZdNiigmQ1CMiCF7xkKiOM2gLjHE/oHwQCuYOaIXcoUaLhdg4NSXzAxgk7VIqOpPjXHk
	 CwkBK78fzwlD4iWdOU4uS/IGkK9n9oksZ8n8YXtHuxbPFlviTTnLHgk7IC6mdev40sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VQpI4pvj3am/anHlkVX67GVQq42JLZlUEdWIR2+vcrc=;
	b=3oukU7YAHAX5c6J4Gj5ff/nJ3u2bvAuw3CNuxKVlBqV4n/IAeav+36voVlq9n5cAeDrT
	 p0BsF8k94dOCgvGLtC+ESNzE4nzEGkvLeiGCXKNnpDHyRUMGzS6ELweUu/wPWb9CMJDnp
	 AhvRIZ7zXol+9/f5guZODQBCjeilhpMmbxyuRoDz1F5yeyrYIFr6YD31ENfQAzpcO6n3k
	 /tI0UUf4TlEbbaw58xEhTaPCv0GFbnxY8BotE/6KvtstqoxMq0tiKJhSuweYU1gsh+lWP
	 a/S/Z9TcuQ8Ie1DIUfAHAYbRe95Z75sKzK5+f+xJl9HWxSNhtjutIk8OgPvG+o26cig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghpA+++A;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333CC606A31D
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 12:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 333CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghpA+++A
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso309741a91.3
        for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 04:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336396; x=1797941196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VQpI4pvj3am/anHlkVX67GVQq42JLZlUEdWIR2+vcrc=;
        b=ghpA+++AcARPDNl+8iQLq7CLLWFSMMXfSRkV1R7JmZEvys3tgulySn0E3gWjnRMh/k
         fSY6EBVnQ8Iq+Rmj6dFZUgQSrjAFsOoLu2tcwrZuzZoTzsEycY4pZdrjl3dMBTDO+iou
         xZBbIW+nlhBY+TwwzCUfuAFISdTBHUuNNu+oIIcVheZTvL7b/N4Irzw7HE5IFX4FrTFG
         BYC6XlSeXVk7xhljWbJvxM7WApVN1mHXyUdnqF9RD38IpTLaB+4WMBu/TlVHifdPwPQe
         8xPb4M3UuP+w9IVbBnrZfTuFzIb1NaCSVJGtdxiMUNrUpcAngXkCpu+xdtl7iVmbavMD
         drlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336396; x=1797941196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VQpI4pvj3am/anHlkVX67GVQq42JLZlUEdWIR2+vcrc=;
        b=tDTgf3GOm2dB9wqZhkSsWHSXXSQ2qBBjGjW4lavs+Vag6qpEr0PqqaXa9k7/HeOulZ
         me9bf1R6OTfyAiuOgB06ZpO+dxgnAN4IUrs2pIjmOPyisS46Ok3leRN3JB3dLmpTQaU1
         M5lTI2WL+EYCvp901NtEKXrAf62oZddzk7WYmVPaRbSFBvbllBtKJTrSJC6kc/1jZPRD
         G1dDr1aCGvEgH7E44S7ngXBOziXnIKdu0bvxVktl0IO5mmYOS229OdL0zG39y36JIZ/C
         Cx5m5w47hyzPLijJGnKZ0ue0wSS5pppp1HGQZOePN7aQCcrvOo1ZQBlFrpV/3BUl2VMj
         mvbw==
X-Forwarded-Encrypted: i=1; AL+hErEMwORm6ZKaQryUFEF4dsjQA0lKdV79rWaWsXEuzLANVxiSo4SpRTOrGHvpRUEy6+AKxM/LoVDeHYiN@vger.kernel.org
X-Gm-Message-State: AB4q+uHMvSnOiWrevJTxEb+oXh4Bk1Tf7ZnUrgF1kv77Rhcp1nxY4sTG
	EByy1npV9UKj1D25LubtA9s6A8nqNnmVsujbjE1PpnI+yKTAM1Xs5xGg
X-Gm-Gg: AZFdTZf30aiFJL+uM5a1/vW2C1eLW7k9zHAodTfPXmGSxtv9fFIux+98UapPLh9DAZC
	SwWB/PIWDgutC56SNw/720RNizRj4ohZi/Q+QXRZ6BJ/elSaoONzjphfHpTwy2e9saxbX46M2DQ
	+i5JsRc9x3+04yyfv/WlBKpIOM+cnW3Dm17ZzHWJxd5ictgjLw1kxvpSrQW5KLmmqWChXGFkb2D
	+3Ol3qD4Mq5jXs1l10rZL9gxLDdlNvlkalwoLOsXI/7vmw4FPmvKduJdHP+/tBpcbFDtnbEBFQH
	5qIBhmbuhsbVj42dHWpxAapGm0Xcf5JfG9gpfkqbnPlCirRELTtFsuOsJ9Xx2YOBLZlUX9MPLJO
	9rkyBPqYYkL5OuV1j7G0vOSdvMKIxOmS8A23qwuTSfqqPGHS3tOHTBbMe49uS7JXWp3kZ5StjxM
	fctRXgS0s015vO8e5ZtcY/z5dFlwkRgiPyOg8R2pledZSRasYJPMhzfEhhLjYGjgIANo03JP5qT
	fN3BPFZFbjUSbn+ZUscRWxhkExTRmyXnjIZBrE7y4QGgdCJmSjok750usG0IBwrIPVZ31yrQtAI
	Wdkh5Vo4L7pcMNvMaB/eqcrEUCM8zgJvNUK3dwnXPHlq00tYblDIiQVZ52CqT9vc2e5BwpU2BBg
	D1iS17dQ6HJF2M/TZal26VV8FVFN8Icf6tjfZpvlS3WbF8vLVvvSvg3MEAxnx5g74
X-Received: by 2002:a17:90b:3c8c:b0:3ab:9c73:12e with SMTP id 98e67ed59e1d1-3b9311c1fe8mr1919615a91.6.1797336396352;
        Tue, 15 Dec 2026 04:06:36 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3db534sm13391842a91.2.2026.12.15.04.06.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:06:35 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: jdelvare@suse.de
Cc: open-iscsi@googlegroups.com,
	linux-scsi@vger.kernel.org,
	Chris Leech <cleech@redhat.com>,
	Mike Christie <michael.christie@oracle.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Ales Novak <alnovak@suse.de>
Subject: Re: [PATCH RFC] scsi: libiscsi: Workaround invalid sense buffer length from NetApp
Date: Tue, 15 Dec 2026 21:06:27 +0900
Message-ID: <20261215120627.1887579-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215120717.03d31ace@endymion>
References: <20261215120717.03d31ace@endymion>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Jean,

Thank you for tracking this down, and sorry for the trouble.
98b87885de4b is my patch.

It rejects both datalen == senselen and datalen == senselen + 1. Your
RFC fixes the first. I think the second may also show up over iSER,
if the target pads the 43-byte segment to 44.

Restoring the old check and clamping the copy should cover both:

	if (datalen < senselen)
		goto invalid_datalen;
	if (senselen > datalen - 2)
		senselen = datalen - 2;

This accepts exactly what was accepted before, and still never reads
past datalen. The warning from your patch could go inside the if.

Best regards,
HyeongJun An

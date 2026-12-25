Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185494;
	b=L0h4msdakqsEMqNZVTv5aHCDTLV9mFTAKh3JAyZ39qC7j/2UOp7uv6qjmdu0/k6YTQgg
	 22pasa+2IkIPBHOZZpqsGY1I4CGE0pwAOJ2nggij1z3mHm9eJVB6tJYNHoDxJ7ylDeiBW
	 s0M3tFN49pdaNPDrRsz5PNEQf2Q24TxpmeyufDhV7cLeLM8kbG7aqR4Spse1SsXGgZG1t
	 J2NnyAjIeXq6JJF4rJC2CvUiNhiU1kdZQ76KWGIDMxnk/u7sqxP46gBDH13dcSuNpOvbZ
	 RqwjIerzA7Dvv1/rXcgY8zM/n75rX3oPCIUIOoW7FxuRXh64THP6CU7HCN/leSe/dfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t4JcOlmIPezGAk9Gsr5Ge8mEt/hVluHsD1S7m9tDvZ8=;
	b=JQRfEYLyk1lcHhRtmogUc+qe29xqZ0wJ+71LwT9lzHzUKGsT2AuF7+9Lvw1c2BFfuYi7
	 qkwim13MwkwZ6Elzo4iOQ1h65O9MDLWisDDYIeW9vEZiNnuaRdUnNNSLLWdNGGvOiCYmT
	 vy7QURxVZ2uvPLA3034PPnbwdbmijwR6KIC1v3fyoS5Vck1g8V05N+diUUnQBlOmMxIG1
	 S4P1ab3NKj3Z01KCAlUU3oXSScAxsJ8vqGQGQsxn1Rn0RyNUp2fngrZdyTTENq0KZIftO
	 DSIQ+MLSSeuUTLDGiKecyFO0KIk2FexXxFjcvwayDjZAaNqtk0xAEMeFf8VhUKkjbgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tTPH/d+g";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DFAC606A31F
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 07:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DFAC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTPH/d+g
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bbeab7f0c3so978022a91.1
        for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 23:58:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798185494; x=1798790294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t4JcOlmIPezGAk9Gsr5Ge8mEt/hVluHsD1S7m9tDvZ8=;
        b=tTPH/d+g7AvC/WwtG2Pl8M2EgK/1amsRXf+0QQ2x7aRuBzeIKt7uaAVb+GNkmfCsg8
         C2ftLNt9FoaL5n6vcxWTZtP+b3L9oD0Ok4pAx3btzLrSMWQ7q//YKDu+J2HQcLeDlqHo
         lEcyQye9Xpm685ao5loYHwrmaEjQJhfHttICnmsJe92BIi1wqPXoN7vErEdSESGhcgS1
         D3MPtLGaKrX21fpMABa4Lp8eglP7emZ7D68mcfj454xNMyr0YcRsH9oFoXQ65qInoH4v
         q+Bf0Y2SFCvGLe1lp8xLuUs0Q4Ow6CDGgoF8rXNqkhRxVpMxq6kBNlpQLaobi7f3Wa8J
         VYCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185494; x=1798790294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t4JcOlmIPezGAk9Gsr5Ge8mEt/hVluHsD1S7m9tDvZ8=;
        b=yO+GSNCz/VPw1Rq9Vlb/7KzFnK5TbfcMQXAPx7Wnr4atZ7WB/M4HwIlYoeXerCp0ii
         Ur5n74zsvGC5wVMtyywJJ8a1GFLgIajjGpTLj7vmLxmiBFWPL7bbxb/YwB5ir7TzhahA
         TnIrLxtWJ7Ns7Gf932FIRFJFw5L2lqQg4xxY+uz5mtOPjFyWdwvpqZixDiCYmXue4TFh
         tzuFz9IZ5Hej67Hnfy6dm/uvRXv1I8LDTLRFXDW8moo47/9YCkUZxGVc0Uc3C5e415Hl
         a2QPeVSL5m8UOKvYm03FOXW4Gq4qs9siQZ0ciM2ybZV+84S8lkzlDYD9J2Btyh29YJU6
         QpZg==
X-Forwarded-Encrypted: i=1; AL+hErFIGTv9omboPJ7DDGOG6QjMnH/wiFl5zOI5tHu4C3V4CKUfEy1SjHAfw1EHUfRBvMlEWTtHgNw9o5HO@vger.kernel.org
X-Gm-Message-State: AB4q+uHrRJcQduYSJBTEE5rieDAT/9vvsLwJD+wQxciI/Mr0FrnNYNZf
	XEET36h9yfdhBkzDY28DCIQIRGsBJgGDi1md7nPpwtmAX/JQTYzAk3bl
X-Gm-Gg: AZFdTZeZQ/oSjXAs1MTfoe1VLcxo5LRnmO35s/bFw+bU3HUfdgKLgB/IwBZ9xreQC5k
	ppFTC+u4xjAlrTzt8el4TeqDRcN8+yNf0GlRJQJg35Fh8i9Zypt04VweEARtdpuBu+ox9SnxQG8
	XsQfVMdNGLri8wX6nYHD/s3zQwNG7PKCRfh4Vuns9PfLP6UjHngGiDOtdZh7u6okbYBssL/7/J7
	2ZiK3+wSiPXQn4/I0vl3hbfZ1ZeVkDBc1b0AKr0pwVJICcdt6JAFs3CSpZCLqUVDRXEzVpD5f5D
	ZH0pdhUcPpmBbhyxMFJ0CkkmOTjPuTnmdBy0M0Hy/o21/rXStDbJYI9zm449FPRfdJmBrrZsEQc
	2roB1QIHIib8bR/i8sq3oN3UjRCzBoBALb1NptDBVwUGUjnakie0r9lYZfTIyGi7TQw5gPo480J
	aTLl3wx/7zaVWjdJgwMHumu6BalzdmfioSSVSMeVBHCSQZqoCWxgV0jQ2tjxwpVagG5gSkQoHrI
	GkhlH41piRBSg/kxqsBtfZNN9f70nQxlGYDyyY1BvvHathazttxTBCRDlop6mXiTAqXNn1beHCS
	KSjQHsvrTGon25iD8+tGZOIYtcZ4ATXAwDfH77Z3vSCXMvGiWJrHIiMBn9Wujsu3FN1CEpRwGJB
	qc3R9NqkOswlASsfk5AsYDUUdrLoVD+UlBRlNFYkUuZCjDvgOFnjhWdT5zZcw40sh6pdF+YI/IO
	Zp9UL+fqrWLRcFsUmsP6gg9CqmCvxj4VfXj6EHQoVYGiJtYeBu1tKRcavdWinDbpQHpmfzxtZJ6
	Q==
X-Received: by 2002:a17:90b:4a89:b0:3bb:89c0:9ebc with SMTP id 98e67ed59e1d1-3bbbb7cc8f8mr6767436a91.34.1798185493592;
        Thu, 24 Dec 2026 23:58:13 -0800 (PST)
Received: from end.8.8.8.8 ([49.244.122.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7d64c49dsm14000204a91.3.2026.12.24.23.58.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 23:58:13 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: Ciro Iriarte <ciro.iriarte+software@gmail.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/4] scsi: target: core: Reject WRITE SAME and UNMAP without a data-out buffer
Date: Fri, 25 Dec 2026 13:43:04 +0545
Message-ID: <20261225075804.87746-1-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <5737067b-9103-4592-b3a9-06b4cd0589e7@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com> <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com> <5737067b-9103-4592-b3a9-06b4cd0589e7@gmail.com>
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

Hi Ciro,

The WRITE SAME part of this overlaps with a patch I posted on 16 Dec,
now at v3:

  [PATCH v3 2/3] scsi: target: sbc: Reject WRITE SAME without a data-out buffer
  https://lore.kernel.org/r/20261218120334.45074-2-sujaltuladhar1231@gmail.com
  v1: https://lore.kernel.org/r/20261216155009.93582-2-sujaltuladhar1231@gmail.com

It makes the same check in sbc_parse_cdb() and returns the same INVALID
FIELD IN COMMAND INFORMATION UNIT. Yours also covers UNMAP, which mine
doesn't.

Martin, so the two don't collide: since mine went out first, could the
UNMAP part of Ciro's patch go on top of it? I'm happy to adjust mine if
you'd rather take it another way.

Thanks,
Sujal

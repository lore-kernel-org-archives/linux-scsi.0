Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220454;
	b=E3UNx5cbWEjkP492CXjz4dv7XODqScM8caV6onrd7en/ov63cJot6KHNdG4GMFKKMx+w
	 MMAXGnOSX3/mvCys671YeDvP2ZexQnnGJSsfvrGGemGX8+b68et/R1z9YEu0/qabm7d61
	 Yn2QZJkipIJ7xvTPY2ZM7zZVVbDv7AJmCj5wBYj/lITgItiJq3oDUmxKYgE4qwRWJ5pKj
	 lmWUs9h3RNokqXSdBj+F/zUVVEVKVYdfqkRvbAkHUTNuSYvZ6Z612A61YcWMDQHw44NqL
	 4Je4lIX+VJr8bN/7MXqfpwS2jREMU0wc4SnKm/+Cef4bm+gPCB5sHhRrZImGGUWP2tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WsoZXKg5L7Xbmmbt+040ze9C7aH9t0TUZTdZzyFtuXo=;
	b=HGAK+dP+jtFq03WxPCY/DCBrhf086G21Z4U6PUe3XKeZG/kevhRJBAinx81BUh0UAZGe
	 vWC3sgA8uIierrkGdRCvN6ZJQuYERgMKfWo8z4xfJ4hw68CI1I5gaYp19WRbIed7M4p5X
	 Rnp6icIU4ZQogjrP1zvytovi1yWs3NnxDocD9BREIZ0ZrYH3TiSSAvPUomAaB5rB/fIUV
	 plIkXTzHnJi9cQfid6pgMYxqTOcORUlDHe3XIEpLFXyqqHZxSzauSBXjdj/Plo61LDgxR
	 Gd1W/p2RneraNs7wj84DlOhk/05pGFLP4Fcsu1TeqM/6ZtmjVrqPmogjw9LbOee6zoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=P3ReRRJT;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66744606A31A
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 14:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66744606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=P3ReRRJT
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c0ace36e8eso1187901e87.0
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 06:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796220452; x=1796825252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WsoZXKg5L7Xbmmbt+040ze9C7aH9t0TUZTdZzyFtuXo=;
        b=P3ReRRJTemY8Ng4naD0HHqnDyKJsz/tDVBUf2cdiC82ndauv398+TEPRK5+7jVK5rQ
         30UEism3uEnH7MIaEvPaNVq+IMK2NHbfok+3qf7L//G/Tme3PaxVuSAHWBKI/oPIrAAq
         ikwBqG7UMXNJlfQnoCfjX188me/SrWJCg8kXmQBuywmsXmIywcz/kPDupy7YB2CghYrZ
         G6gXP6RIOViFbr7atV1xWoyCCiJ0/+Pf9dM/cKGLuzy8F1kJ7T0sEwVFUD07uJ+i5D7I
         0ncNx+3uGTS4UpLqYX1I3Apk/Setu4AfQwxE6YDdU+MhlQDVdv+qIJfVYE0mrkz4030Z
         SjJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220452; x=1796825252;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WsoZXKg5L7Xbmmbt+040ze9C7aH9t0TUZTdZzyFtuXo=;
        b=FF9cBv5Epcac8NLXr0aEV/QJR9s05wHZZeBs5lsE63Voud4xBe/chuMJkMGtkhyP+O
         N6AwG9CnuPGXPaLJMApcmaL2xfYoVf9dMaRNd1CrB3cBA33QS0HkRu6e4Ih4uFzgDLLk
         B732Anf4yiAj9uv5QYzuiiMciv3CYFtH6CTAKCYB99pynbdSzc5VwvW7Lp/W4rQNI73e
         NC/Wp4DwyeY4U/W0vHo7NGScU0RpJSaiG4r9eBb16BGQvv1SaW/8N7xVdyMhchsJBuNX
         3zVv2LN7jAi5CNGxZudMPOCzAYivKC+9BfzT5EBYALPEWc+7/FzmyxoF0avMaDe2vwGW
         1Rkw==
X-Forwarded-Encrypted: i=1; AL+hErH+Pn2Vmys1H5nnJBzYRLfWdJ6w9KVG/34nXD4gM2B+BqXPt3SvmOfxlAJxFxBkXLOVzXLO3UKohFUx@vger.kernel.org
X-Gm-Message-State: APuU4Z+BBBIyTNnZmmDLa9GIOU2UoO5YT8O2FkSRe7shO8yeKaixO+o9
	NDisaj0SEF9CAJHOzHaIc6rbg232LsS5JGIO/jHcUfLJvY7C0MQt3/aVdfytuB2iIy8=
X-Gm-Gg: AZFdTZd7WaBe1H4h7UBS+rUHiSPjUgBSP7rhDx1yjoi9JEs/zoLfQihozTL5hUq5NzA
	3Kl+S6zj61yCBOGXhLQH7+wHvUl8KUE/J7Q5SPK2vfOOIUtY10bPOqysnm4YOAlSOWzmwqY3jbL
	FW3eDphIuQj+eEc10cKORSN8bqX+Dbh10uQTB11TrD84guS+ZrsK2YAJWgp/QTUzCw015d7IDUO
	Rc5Mj3Pcvsdvz7viUKqiduJSV4foNfi+Ql7vjSQ+Uw1ZhG5xhFz+A195oVmPLOuQIHT6qLEOHyh
	ngksPSTAHqlw1hzGEToRbFVnhxn+7+Kw5ubJ2bFo6MErVq42vSeD/CLubQ7nUFsCHYt3DfPfu2d
	46zDQqc708JzF8JS+hWjibN6DkQjghVCu6KkedAL0rG0D1cZh4ojFXCZ5em7DRo2FikZ14ED8Oj
	i7FcYiU4ADsDYyZ7YLXaRB3fda3wgrbUHfx34TT0EWGVVAgFrxADGpDaeHHG49gGRyzUL8+i7ft
	5uQ7wJFulBsijVURoYvOYEA/6Btwmhq3ZTBX60H3KKHDvdbLOEoNAkleWQRw87ktz/5o+NUYC0H
	z8jjQklZWLBNR893axZN7BkxDmijYlx7Q3TCxrsSZmjHiNw3FSHML5S0dOrs/kVTxzdXJg==
X-Received: by 2002:a05:6512:6313:b0:5c1:ac32:9904 with SMTP id 2adb3069b0e04-5c1bc80e619mr12974603e87.3.1796220452561;
        Wed, 02 Dec 2026 06:07:32 -0800 (PST)
Received: from thyme (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c32313f9a0sm5928404e87.58.2026.12.02.06.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:07:32 -0800 (PST)
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-scsi@vger.kernel.org
Subject: [PATCH 0/2] scsi: core: SG_SCSI_RESET and runtime PM fixes
Date: Wed,  2 Dec 2026 16:07:11 +0200
Message-ID: <20261202140713.1614683-1-vladimir.zapolskiy@linaro.org>
X-Mailer: git-send-email 2.53.0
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

The changeset contains two independent fixes found during UFS stress
testing:

1) scsi: core: Clear cmd->flags of requests failed in scsi_queue_rq()

When scsi_queue_rq() fails a request, blk-mq completes it without
scsi_end_request(), so cmd->flags was never cleared. The preserved
SCMD_FAIL_IF_RECOVERING flag stayed set on the request. With a tag
set shared by several LUNs, the next user of that request (e.g.
an ext4 journal write to another LUN) was failed with BLK_STS_OFFLINE
during error recovery instead of being requeued.

2) scsi: core: Resume the device before an SG_SCSI_RESET reset

scsi_ioctl_reset() resumed the host but not the device, and then
a runtime-suspended device could not receive the TMF (on UFS the LU
reset timed out over a hibernated link), and resumes triggered by I/O
during the reset failed at once because of SCMD_FAIL_IF_RECOVERING.

Vladimir Zapolskiy (2):
  scsi: core: Clear cmd->flags of requests failed in scsi_queue_rq()
  scsi: core: Resume the device before an SG_SCSI_RESET reset

 drivers/scsi/scsi_error.c | 6 +++++-
 drivers/scsi/scsi_lib.c   | 2 ++
 2 files changed, 7 insertions(+), 1 deletion(-)

-- 
2.53.0


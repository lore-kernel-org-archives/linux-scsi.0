Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662079;
	b=H5nl+5nULapqn+bzNlQtjTWQQBLwLGBwuaI9PwdaFJWWMqYb8oolbhaJzIU9F4gw146C
	 VdvnAqCHep3nTMZv1yls8Qo2X7iH9i8uyLu/d2yfHS4uypKFspRI/JVgMGMMOrmaYdWO7
	 +IsSAO2wlSRnRTltcvfahC39Yqr5NVVro2LsBgYJuM6OUmncMWL8JCLItMHB7BlPvywgM
	 /yp9ENKVWewe5fJu6reEEtYlDjOR+yi1c8BYC6dwjYHZcNJjGy+Qypv4I9dkKGb3+f79R
	 Z98flxU5D3MNW68k+Ym2Hv6f9B1gjTk928mefPaBzCgGLXj2B0g92/K9LNRHHK1yNIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:In-Reply-To:References:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VsBavw0XWhhWwahwQ4/D25mXBQXgILIMU5aOcBmy9Qk=;
	b=scE8AknCQlPUmgLELswLn2eyIYHCJ1Fee52p+9rSLvOb8she/fXGlAnYYaZbm/gphxz8
	 mxjh7+qKF6kA3KVYfkH/kdluaHIpwIULhTyzqNH0gQw4YoFIYyuHZLrs2aifwR5616DMJ
	 IzvuNOVzJH1utgBV+Zv2jU4F49nbt2BcfaM+ur7ZKX9CczwjDVR8smoOMkv4hqpJRBgX+
	 RPRDByupHZVpf7QfcaVG9bIl/5E88J4AmXH4yFYDvEMxPtSx43E/7LqhzVMp295t7gCuf
	 G4vig0NTmV0m68nSznkQJSxDkib9T15SIJFY/f/1qaroHOVlnv7QaN/mDT59Y6wA9FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNAtUuwq;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECBD606A31D
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 16:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ECBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNAtUuwq
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04f61282dso21547035ad.1
        for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 08:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662078; x=1797266878; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VsBavw0XWhhWwahwQ4/D25mXBQXgILIMU5aOcBmy9Qk=;
        b=qNAtUuwqG+ozB3JBGALZMH9f1/HSQExkEE/keGOAXbqMAgq1LhgBlq3S16TGzL6cX2
         3H4NMJW7EzfbJNW6HIQM7jM4UJZWZq6jS00QMZd5hghSAwGEshs/8GPONq9zXtPlUwoL
         Ko/vq22HS4sv0gUlD1Ka1wHrS0gaVf95wx5GGFoJdT1UR/kLKXu62CugBfMch6KI7lEq
         09zwtMn7QfCDIppFj3L5s0dxz/rrGBOgUMzX05qZ7YW++NwIIoKS05ijVqQgV/7RmLJF
         Luy7hKhVbUcXpyqyCGqV9xqGh4cSa/yk33Lpm5ruysEnIZPxp7FtNQwh5RnLLMshbSRC
         cRPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662078; x=1797266878;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VsBavw0XWhhWwahwQ4/D25mXBQXgILIMU5aOcBmy9Qk=;
        b=e6QmU8HmnJj1xHQqLKS7YnEwPRxzkplmNmJIlsR5HcjuRlVKGZrJr6/wonFfuag6Xh
         rl8+HqdrBca+io7XDOVBKUbNUQvXA/nyaixvfvNTKgRcx2Yv9ZegpgiE0DGZxxyEFqH+
         9xnkE4QeH9W8pQ4hQt6JxjA8f6/mQCEuTol/6CmY2ki9A3s5GVy7qjWqDCDNLLXx7DX+
         gruyODGcNzw4tiPcacgX8CFfGWRPC3f1lI/Ck9H2ahX6FJFoep37874kjWxmp1u5+Ac1
         c5yWLRRk310oFg8cQ297md2KLqZsriNgZn2eVON8WgtoPmvqFHMsk8wV3I9EX7/SpCO4
         T1Aw==
X-Forwarded-Encrypted: i=1; AL+hErEVaV7OYy4pZXqjQtI+ezK+PcrAnH5WVLADTfhm4CGJoX2pYZ5/tk1vjgwmV1QHouYQIjMLg31MwLxl@vger.kernel.org
X-Gm-Message-State: AB4q+uFCcHyDgjxt8JkquJeDzNtWDuDeUeOlMIL3HVpZyg3Upi6bnfkW
	/+33xwyaMg1nRnwD3JbVg/dOBcesPxIHzPyFcYqo/nzmnBrFGCAGGimp
X-Gm-Gg: AZFdTZf7GIJbkoHu9nb1U3WhpkISASZZtHHNJOh4fE2RihJXl9c3/iM3lhSMMnmlbot
	cR88QwjY3Hqfdt6EHAkePgjEGpJrwIPrZHnQ0ypu0kfBwHwZUCdjatdaTwpSAlzXS0MlWglSTR6
	kRcmw7ZzWiGfoKa9K98NiB8Ba4WQ3zOhOuHNV9heTw0fSnH6beOAAxZmUjDznc628rJXc2/EVr6
	UPtjmrVCPJ+1aoHlBZcr0ck85ZkEQeHGFW39UykwgzNv3+7pjAuzsCcav8Oumewi+yjQBuX6UU3
	XtUxl15E9T5fG0J5SoSzVbg10rSz0xXCqlSkMX6QUiNbdYrm+C4ixWLkMeV+d9JShP0ZzZdsefU
	lG9hLT1ZiJVxCnrCqTDqiFkddBY8XgB6uPvu30r43o+PYoFDqyJqAYG/kSVaPOChc1TNRkMGiiy
	1TEane/M3pfz0ZoOpW7lZPRXWeX7JPOAvUufK+KKXGPQ+5cGaru0bL+lpk3PurYPIdkSc40TShf
	MGLl8JBwgMWOEn0bNdZBkG94UW6tphrSyk9DzJtPOMMRnVzU6m+ozVsRGyP/E9LDGIGRBFAXNEn
	wLWmiSTMwfDpr234dHT7y0fDwAKxqQVnfcbvhNgpYq4T2bZvlfj8J3YOSCvbbgD06RRue7XByQ=
	=
X-Received: by 2002:a17:90b:4d0b:b0:3b0:9e2c:9b5f with SMTP id 98e67ed59e1d1-3b5e054f0d0mr9639976a91.2.1796662078427;
        Mon, 07 Dec 2026 08:47:58 -0800 (PST)
Received: from nb-x1-03 ([181.120.144.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84ba82729sm53855a91.1.2026.12.07.08.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:47:57 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Ram Vegesna <ram.vegesna@broadcom.com>, "Martin K. Petersen" <mkp@kernel.org>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <b82e2805-2368-43c6-9686-927fcf8731d6@gmail.com>
References: <b82e2805-2368-43c6-9686-927fcf8731d6@gmail.com>
Subject: [PATCH v2 0/2] scsi: elx: efct: report residual for status-only Data-In responses
Date: Mon, 07 Dec 2026 13:47:44 -0300
Message-ID: <0de2a8a5-7f1d-4b9c-b3d8-5fc1c8c05f4c@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a Data-In command ends with CHECK CONDITION before any data is
sent, efct's FCP_RSP has no FCP_RESID_UNDER, and a qla2xxx initiator
completes the command with DID_ERROR ("Dropped frame(s) detected").
Patch 2 fixes that; it is v1 with the comment corrected.

Sashiko's review of v1 pointed out that the residual is an int while
FCP_DL is a u32, so an FCP_DL of 2 GiB or more wraps and goes out as an
overrun. The same wrap was already in efct_scsi_send_resp() and in the
two places that negate LIO's u32 residual_count. Patch 1 widens the
residual to s64 first.

Changes in v2:
- New patch 1: widen the response residual to s64 (Sashiko, Medium).
- Patch 2: replace the old comment, which had the sign backwards,
  with one that states the convention (Sashiko, Low).

v1: https://lore.kernel.org/r/b82e2805-2368-43c6-9686-927fcf8731d6@gmail.com/

Tested on an LPe31004 (efct) exporting TCMU tape devices to a QLE2662
initiator: 30 reads into a filemark and 10 INQUIRYs after a LUN reset
logged no "Dropped frame(s)", and a 64 MiB write/read compared equal.
The 2 GiB case was not reproduced on hardware.

Ciro Iriarte (2):
  scsi: elx: efct: widen the response residual to s64
  scsi: elx: efct: report residual for status-only Data-In responses

 drivers/scsi/elx/efct/efct_lio.c  | 17 ++++++++++++-----
 drivers/scsi/elx/efct/efct_scsi.c |  4 ++--
 drivers/scsi/elx/efct/efct_scsi.h |  2 +-
 3 files changed, 15 insertions(+), 8 deletions(-)

-- 
2.55.0


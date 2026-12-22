Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923247;
	b=iopEj0Gi0sGrbiGFQUCAt3eXWSpO47uL97bzMnXIFJhBxk+gytJ6jGAZF8m6Z407VG1S
	 pF1/H2IzFa9sDam52Vq0xDAx6vXahRACaTCmNHaQoF5n4UvXIt/virmXKFa1pIaMgQv2C
	 WF9yTHwrQ6C5+wFbbIDNzY8qOMLUI74HhUR8xAPxnH3tn83M2J3OfUZURSLR1pPA14nMl
	 AiUCxu0Rri49bq6/s+liMzA0mJC8X03BfEFDayS/tZ40fvlqTxpGGcSL7ng6WwoYK6Cxs
	 OCl8ITFwhB6octS4z1hwTrFsNFbagTeE6gD7FUsMMWNz6K870yqawl/ocO7D2M4kXNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PrpJ0gH3K2ffGCTwv73z6P3DzXoqyCKILcof0/RBAUY=;
	b=L7RPJXLBldMBopK74+ns0u82vAxmLfeKIzxnVJ1pwUGgnhSvnmCvNbvLq0daxuu7QPeD
	 qyJpjpA/Jc5QoipvX/kqJ/b1upbQ67AVSaAsk3aJpU5i3EP/Kg752qOGCrY+71RI7XEY2
	 JebdibfNgfc4QcsVVvVwUydhHd+zOdGofiECoXR8nKXLiQwR3wTYuLwnashg1JFLzr51H
	 LwLaYxUYPZMHRBcxQ3K+WBdR6kl51c59lcjL/yx1+FJi0wL9ZQ9PE20qj14t6KEIKVXd1
	 PFAV3+xYu1/ev9L0vnEXsb+SYxdnajh6Xd5aXFscDieyS0hqG21xh+nPSMlm3BXpgLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJRc4XZ5;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D530606A334
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 07:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D530606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJRc4XZ5
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so198648a91.1
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 23:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923246; x=1798528046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PrpJ0gH3K2ffGCTwv73z6P3DzXoqyCKILcof0/RBAUY=;
        b=TJRc4XZ5VT+6l5E09JCYlaLv2gJGZrTdujE39G16qjFBt4PO1ePxgJsLmvXr2d1kk0
         zlhtqOOgxA9FAzfpPxYhozlqbLtBtDjKiKbtVOiKQZXvxN2VTy5ZX43YqpcrgH46AfrR
         MkQdHoeztrMjsw20N4Zk9NbBWx6hSyPH+vSfL9/jyIfRp7Zhm++GVeGZKs0OTAO2zCnY
         iY28DDA3Bqfr1tN9K9VBTgFzcXQLTKchYejp89QmsPW7f1y8TrU3OHfGmKrfrtk0ArPK
         9wIVYOsLNRB4wqhN3tY6cDaS3sa3z8LuUp+9qEWgtcBbFzsFTJK8kz1nykOxqX/Ax+Wj
         k9Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923246; x=1798528046;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PrpJ0gH3K2ffGCTwv73z6P3DzXoqyCKILcof0/RBAUY=;
        b=J9j7wAetDmeAUBWQJzeC/Bgd23zrnb7a4J3+fyU4L1Fhl0pS0xfOkcdX+FkvWfip93
         A88ldRqvooJUP2kku3hK+oYsNREixTOGqNs8Bbu4pK4yyz6VWsXVOUcOzAElee77xGbD
         0vfflVGa4AQiIn4Fb5NrXnlwQu/yOscXTD+cc8ooC33I0NadNegSW9IYKjZuEmnacGLl
         UAm8KeDf/IwN5QE8Xdrbcaz0/nL9MI501V0sndPRS9kBzdL8cdCksrV9pmATRfMnNNJM
         47AqoeQ1IHR4pK/FZV6fftcfDsVNlzuoy2WTKD3X10y984MfQy2sDxmRbTJ0fIYbukOM
         iSdw==
X-Forwarded-Encrypted: i=1; AL+hErEKzdZGPSQhf7lhOSn85bOj6KRZyCnnIfITw44KT6BHJs6fg5/TvkGBF4AYtUbDd9dLIt2JR7QKI7cJ@vger.kernel.org
X-Gm-Message-State: AB4q+uE/r6qSgR/iSix3+AzZCwFV59FOm0TNCws08kEV2K35a3CpmHaE
	fROlnMbSmSUgGgpfCOV4r2kJV+OdExZRN3S6ndXNfFTFl/h8SBP37zTO
X-Gm-Gg: AZFdTZeMPRnkcruD5pBCBVToZVACkEY4X4sGAMS7/a4Njp5GW5KJd5lgxWN/mSNrBTr
	hEF2EPaOXcRgkkEgGpNbNKbopOwGU0ebw0xgbtgh4YAfcjTrfGyC2HwBPD/NnriuvbwV6iKZHCd
	ArS5AYgrSzB/+BY98gdiRmXcI2w0UU1EvpXR4H7P5tbQiBZVlwF+IIYnpSHIdino8grIosiCiUh
	A8n0MdjaKyrgP3vTTMqmJnSjT/C97TvgfgGawpQjI4XLAZ+P3lpIrun7ZDLS+kenvrJsKmz/btH
	m25bx3UaVRh7cQZI1yhuA/SxGnhGzVllBv3Delsz24lBDDYh3V/DUuJPp4UO5AZOx9kmgkq6wty
	QIPF7ByHEcushqKcPvdq6xwphk0dAZp2JYed/bqYBVUVUp7UNHH6RamNYDQrypI93/SLdV0DAqq
	0cXgfxjXSWh+FwcNEv8bnk+LFUzeDWVydhOJikyZ+DvNPs74GPxpwSRuAwqDkWEk4Bl5Er0qfyh
	sDZV3WaRZnha4gEqSOTEoXJa+sCLjYbaIvWDLniEfLL5snEeGjb7QxpDWrFEqY+w/HXzMAoMvzX
	KcafKzzni77CBov9Hp9KrfN+pVWaMPuGD2Dtok4RtoGiPhO5jW+/Zaeoclz/2VQhZwYAq8bmAga
	THaJlYQ5LwZDIMhTjGw==
X-Received: by 2002:a17:90b:4b89:b0:3bb:aac9:f8ad with SMTP id 98e67ed59e1d1-3bbbaf8e6admr1038046a91.7.1797923245571;
        Mon, 21 Dec 2026 23:07:25 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm15569305a91.0.2026.12.21.23.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:07:25 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] scsi: target: core: Two persistent reservation fixes
Date: Tue, 22 Dec 2026 04:06:40 -0300
Message-ID: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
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

Two independent fixes found while testing the I_T nexus series [1] on an
iSCSI ramdisk LUN with two initiators.

Patch 1: under a Write Exclusive reservation, a registered non-holder
gets RESERVATION CONFLICT for no-data commands (VERIFY, START STOP UNIT,
SYNCHRONIZE CACHE, SEEK) that an unregistered non-holder may issue.
Tagged for stable.

Patch 2: a format 01b iSCSI TransportID is accepted with an empty ISID or
one that is not twelve hex digits. SPEC_I_PT and REGISTER AND MOVE then
create registrations that no session can match; REGISTER AND MOVE even
moves the reservation to such an I_T nexus.

Both were reproduced on v6.12.113 and tested there with the fixes ported,
with the different- and same-initiator PR suites from [1] unchanged.
drivers/target compiles with W=1 and no new warnings after each patch.

The same testing found a reference count underflow in REGISTER AND MOVE
to a destination that is not yet registered; a fix for it will follow
separately.

[1] https://lore.kernel.org/all/362d9b46-7a57-41e6-baf8-d281479beced@gmail.com/

Ciro Iriarte (2):
  scsi: target: core: Fix no-data commands from Write Exclusive
    registrants
  scsi: target: core: Reject malformed ISIDs in iSCSI TransportIDs

 drivers/target/target_core_fabric_lib.c | 17 +++++++++++------
 drivers/target/target_core_pr.c         | 24 ++++++++++++------------
 2 files changed, 23 insertions(+), 18 deletions(-)

-- 
2.55.0


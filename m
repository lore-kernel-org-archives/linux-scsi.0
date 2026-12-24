Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075981;
	b=EmDfCh/Knn1FpMEAd6AxGbtCgd8TEZ4KgLM8dfHTZxp4iUQ96ITNgyGBqT9hw/KFu/bE
	 U1zLNj/OpFzRK5k4ewAHBjLMpeme4Tx4T0V8bMLjbESlzGSoJQL9OEiq5s7PvK004/5+v
	 ySc88KsbcZLnZyTwe4izf/O+xUNbsbjTxIHtrYkBasdl28HVL2aSIAivhUkypNrd17rzm
	 xIVUnrYm4h1sgUdUmOzvNXzGNXK1funG6zEl0EXyhBYh3ETkq1iRJfg15pOJVcG1cjocU
	 KIyWRHqCygJYqn8XCIs94tmM5tcpDHld+RfrtVsgZ9IxJAc6gGvRAqIO14xvtbxYyqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RF+n/NUe2RLFBxde9J5MrQGmdi+Ng8tEkHdivS3jAlk=;
	b=N+UcJFOpATPw9HZvSbCicEuj8IjpL+lPVRfh2v9A0vW+t17cquuIgjpFaaCTI6LLHSUT
	 6L7HWGrnOPGblLqFB+Ek8N1+jiEhDM6J6Ld1htu01CDX/cXfIlbjuLh75kc/AWze+ks2e
	 iRcv7IStZ1iHLkRziN92xl+LeVmhv5nEbgiuAdk8344Ch+nQiAhjeIG49lt+Hv7sAS4Xd
	 voMe0BoZU8L9Sw35ZrUgjCHQjFnHH4wj7gbrYPTk1QCMYnShBBobFffSQLaa6A8CMqnlR
	 QJJyIgNh/Catkk5jFVqFohN12ZqAp42SbW6iGBj87cl25gpUcoZhsgW/4RV9Fg2e69g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q901bJ8f;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5193606A31A
	for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 01:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5193606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q901bJ8f
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1583598a91.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 17:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075980; x=1798680780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RF+n/NUe2RLFBxde9J5MrQGmdi+Ng8tEkHdivS3jAlk=;
        b=Q901bJ8fbNyw6MShPwyKSFqpZaR5aNgurgLFCTZ8R3gJkUFDd167Dgawlftnsk6GHb
         J/uW6tW2FKKRJOwgVcKTlGxgPntgJQCJapg7ytjo8zzIS9BWE8nb3b8nPYNMG4RHjgEc
         erefau9i62E4LFK+IoZ2ws5Gry7TRyVzSdDV/ec7CDThyx4Jw0L6e7gSCoG6ukSrLF3k
         oNc0UVwo7hB3/SOw7aS/wCFWs675oSLC0I9zGsxv1bUllt3EkkSz2+6Mxc1hH/XEVtyo
         Zo1YPVSbWLw3rlE36jjC/7OucW4jaaPJYefCkZMb6qbsOfyiNM1V/nyfJwBOCWQAE8nu
         DCTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075980; x=1798680780;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RF+n/NUe2RLFBxde9J5MrQGmdi+Ng8tEkHdivS3jAlk=;
        b=Ee9mhFm6nyMyRquI+w4rOfZhZkfJPBr/2E/AyVq179j87iCaXd2KaOn8Q9Xlj/2RFC
         tFU72EBxLQBM3qUAoTXO4j/0RDsqkBBNkulEbfZdyZO0VcJ1v4hd0jcRZQCreEowKHf3
         vD9iY2t5uIhUm34/wMnZjoLwtcMu0FRTBZA6/Ux/ymj+Nw0guCWS/aStQ6eqjcgwpGIg
         h59XnD1JQxYj39UBqndyEW4nw5TLiOvaDmqOrj1FtPQNAH3Wpr+Vsb1dKhLRNzjBqWH3
         +Asne8ZbHgSJdfClYathFxlmGbLaUAYyA6z8SjHgvZf1dSkSJkM0uf5w4g+SqoB0Rs4E
         fosA==
X-Forwarded-Encrypted: i=1; AL+hErGX7YlhqPueU+idOzrANDyUPI8CLyi7aX9pOs72AKmQeew758SB4q7hgynU5PRcyD/dY2ChIoSnxEda@vger.kernel.org
X-Gm-Message-State: AB4q+uFFUIN03SH1WNeOAOwIS5F3Bf67isLdXB/4r2BqZ9bLqzpKCzRu
	3kRFYP/DLOLlxnzcP63mMJXh91jtBMTQnoGMztaAjpdWCE50V+2xdLR8
X-Gm-Gg: AZFdTZe928+q0XjnSa2Y82zs/4OPwq3QrRvJ7ABgNN+WaEO2YJciUDck6F26cRRWFoz
	kcGemtUxmiA8+cxVtBNqfiQsg4qtk56udPA5HDKXN0ejjwBAZ/tOX3oqTAua302j5XYIJSHVqd/
	viookgvDOYcccV44svrA7Aq5+cnsYN0DMGJYJqEIRFzvh8zDEAcUn6ls6WE/D28WSrfKva9DMr1
	h96R5aAlu9ypK6xpIt4+NST2RfodmDDezpMwYz5shTCPPoND92Ryn5/5sOuglx8GtK0jajXbenj
	R6ZP11hPxAM3+NdRP4TNGwjOrgRLq9NPCSDQev40gthEr8MUu7Oq2/A+E9E79tTSKgyeBBbAiYX
	ObQOphEejcCPSzfL4NOGROcIrnTokd7v6RzgJxgvZvhdZFK1VT39TnPaHUBkUg48CPmWKyKsOFN
	KW9jXflUASnu7eku026cXefZdeRncIP5XM/E3cUfIciY5k2VMi1vZjQhOYFaYnLsyX3Bk4X0AaQ
	pVRnJmsyZUpG9ZA4GCuC/BqNJmd6+2EPPLJ2F9t7LFrKca0UoGObneinhUbZyOHnMZ6YJTtBDDy
	BUfSJ+k+tLsCO9J9niGppXbLPC5dI4JWMt01h4UsQUyG6IgKoi5n0LoFql+jCfnc6Fewy1y4VCk
	q6x6enqtaF2wzCsfon3w3ZwGgsTrt0RIzTJ7glK5tROwcGqMysdGsrWTCUfb+nbdWnwvDKeDejq
	d0RIm3MqbNmKn0ui+J07jBRRmETTdsACgESk9jar2VzT2xC+6XK74E7HsttJBHL3zNfE/Rmquxk
	7a64M2BEIfoCp5+YKS84MZRDr8MwU6n0p/YSrh39UIdrJ3VkJIa8BV28mHj8SJ2FQoNefUwuuDq
X-Received: by 2002:a17:90b:2244:b0:3bb:6705:2651 with SMTP id 98e67ed59e1d1-3bbbb482bdamr4138129a91.16.1798075980046;
        Wed, 23 Dec 2026 17:33:00 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm22905370a91.10.2026.12.23.17.32.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:32:59 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Maurizio Lombardi <mlombard@redhat.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Sujal Tuladhar <sujaltuladhar1231@gmail.com>,
	Rongen Wang <security@nitrohex.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] scsi: target: iscsi: fix session use-after-free on non-leading login
Date: Thu, 24 Dec 2026 12:02:38 +1030
Message-Id: <cover.1798073391.git.danjwade95@gmail.com>
X-Mailer: git-send-email 2.39.0.windows.2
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

A non-leading login can attach a connection to a session that
iscsit_close_connection() is already freeing. Patch 3 checks for that
before attaching.

Patch 2 is new and fixes the leak Sashiko found in v2. It leaks without
the series too.

Rongen Wang also posted fixes for these two after v2:
https://lore.kernel.org/all/20261127-b4-lio-iscsi-session-closing-v2-0-a3ac8e88cbad@nitrohex.com/
Patch 2 does the same as 2/2 there, plus the locking for the race
Sashiko found in it.

Tested over TCP with KASAN and lockdep. iSER and cxgbit are not tested.
An AI coding assistant helped with finding the bugs and with the
patches. A reproducer is available on request.

v3:
- new patch 2
- patch 3 (was 2/3): drop the ISCSI_TF_EXPIRED check, patch 2 covers it
- patch 3: clean up with iscsi_target_login_sess_out(), don't count a
  refused login as a success
- drop the old 3/3, b30d7199af28 ("scsi: target: iscsi: Run the
  Time2Retain handler in process context") fixed that
- rebase on mainline

v2: https://lore.kernel.org/all/cover.1794739041.git.danjwade95@gmail.com/
v1: https://lore.kernel.org/linux-scsi/cover.1794732723.git.danjwade95@gmail.com/

Daniel Wade (3):
  scsi: target: iscsi: factor out iscsit_stop_kthreads()
  scsi: target: iscsi: don't expire a session that a login is joining
  scsi: target: iscsi: don't attach a connection to a closing session

 drivers/target/iscsi/iscsi_target_erl0.c  |  13 +++
 drivers/target/iscsi/iscsi_target_login.c | 105 ++++++++++++++++------
 drivers/target/iscsi/iscsi_target_login.h |   1 +
 drivers/target/iscsi/iscsi_target_nego.c  |  17 +---
 4 files changed, 92 insertions(+), 44 deletions(-)

-- 
2.39.0.windows.2


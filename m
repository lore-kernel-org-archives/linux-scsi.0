Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777563;
	b=MoKqX9UfzSmD0eFrMmfdGk+0PwinG+1T2Qi/tbLxBGq5YB9/iNLJK+OaWthLX/uqlChP
	 wNh6C3idpRPfUnH7Vn5ppCsVFEjGUO6QM7ir5LAVBfI4Y2le34/y2xulpZkUk3Pid+GaT
	 7tCrOFXrlbMTCxWTwO8LuX63JoBmlAsjqmpOkOy97NiN50RMOYn4gCmctCbY8uZRS/Ve7
	 cGYOibSQImebfD3JIGtS4A6TAmS553eTsHPGpkt5zhzS6hYVAynHIUkhsfhtUwofenSIi
	 X5CJqzdRu4uo5/UTNixjJclRQuLBIkYrjiLp2DL2HxWybHae6bmERBsUoXx1t4a48iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=j6OG5bIFp9poNYXEbEsClypeJt+kTQGZrfCgcDz5hmY=;
	b=3+9AdAmciZOhKYkd/bldartsPTEWD3RS7UqPSxXem75TdM9DL4IsVPmg5Mmx5m2OFnqT
	 ofKbnMQ4ZnR70MummzO3blLmgmYWKId2q7wuSADm8QGw48AnNNx6Ml7rbL/FOnHbsyfSx
	 rxVf/SxPbMhX5Ej4S3PZ1Xhk7NLAV5NrWFqjsV3xIEOGCjA7Y7f0zvQOgUey+1mIrSVGW
	 yN/YCZBa04ByBDSNIwKVHMyE0cHOx2RkYfidY4KqDmDO2RfO4Lq2MpZlBP4naq/WtBjC8
	 IlHEZzlFcRv0JLZ96sD9JikRW6Q7swGCfTGFZDzC2BSblFgqEuAmUjT3rSF9eIJiF6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=LbboGtL4;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 061F0606A31D
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 00:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 061F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=LbboGtL4
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a357b1c649so232315f8f.3
        for <linux-scsi@vger.kernel.org>; Tue, 08 Dec 2026 16:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796777560; x=1797382360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j6OG5bIFp9poNYXEbEsClypeJt+kTQGZrfCgcDz5hmY=;
        b=LbboGtL4OAN0WtUJu/IedZw8oRAC96gFbQ3FMbwY8wQGkXaCadOUmHNE3lYxuCqB+r
         cl191q1TA2EAbD5I9wnR3gEuwqH6L53JqmVTauh0lXP47NoiqkdpxlecmIJprtaV07lz
         NSHmxoWV6JCQvCD8F1M3huuLlUbqNha+4LuIuBjUumMf9rqjyjjJqvch+5HVll7UPHlz
         PI6LSmbBA7sg9Iqb8bHGgtiS72AJ1CUQG87/mvN63fEXWQ2hcg1VRUEnU3moePTkQnh7
         LlM7h1CYJFH0cuqUzNqeKJTWIUCMsH7zbrf6vEqGwSMlsBD7s8o6E80jTj8iZBL6FIFe
         MZ8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796777560; x=1797382360;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j6OG5bIFp9poNYXEbEsClypeJt+kTQGZrfCgcDz5hmY=;
        b=T0eNaNPY9kTFOvgCy8qYZrTkX2G1+IfpQwhRmBkxIPA3Tt9fo4Vhz+nS7hyx+CtTQA
         gPtok1Q2b/JbaX22C3HHXJYzEJt5X577GMkaW8GdHT6KJvdevgRFmNWTzwpMhd9xC+XJ
         q1knIP/qO1bLyvOC/b9t0z/p0y4sQXnDorMxc3ZxbxxiFn0Ok4zGEMPU/QHfFNuBAeIx
         gPOw95K3kCw0KtOdxmuNOsoqSdV0OHj+HjQBCOf2MpDaHGLkanVfbMJfqAh8BTHqiAaz
         1q9ruCdZB2MvwvwTV4Yms4cKK32ygxrB+iE2OwJgzyMhWQVfifD09GXkwa6H1rcZJhdO
         8+vw==
X-Gm-Message-State: AB4q+uG5beObaO1MSBE48LAmcDyysQqu49ZyTgJEZSRSYX0WxJNzLVXd
	pcrAwHLRy/WmB7rVMqbV8UAzGiS6sz37pr+Wt7kwjvvvXaoSgEDYSNoTvh7ui8ybO0k=
X-Gm-Gg: AZFdTZemX8e6IlLea69sX8Pt4Cw7i1fRdO+wcffN78w7k134aUDeyH1udcGk7honB+z
	EgrHp7wDuL6d8ut7hH5GJULtAYejQ+uLtrwBPgb5B3HUFoMI3FsxwE17GEXSUhvlKp226DHCwdE
	g3Kzx8BTnRAkbOlYWEQHq6SMlvUoxWoT5uXHuBVSVG6v07ckaFVkZfo339SWooKztHja5Of0A2b
	yWJgtbMd6bPf4TZxXrDcdvflyvDueSM1Fp8eLtO0eLpsKerWrH731DNzgcXbpUpL2vvYzdLlX1T
	GbG1T4Q4EE0pwxwpFE68Wd2rFeXY0/p6Gy1uZm4tHNVM/e9nykB6wHluOAGbJjkuMCGUXLpmhPr
	Td7xGKhdRmtDR8FCYFEtzvv/gezshuY0KrvYDd4vFaLbrdQaGX3reXhs511fSrLnWH1O8M4EhqF
	Q9bixmt1wsktB8WYeXKMo3yIcbjJ5BtPTblmPrwy6E/T25+AHYxjgaym87ETJoM+n+HUeJuCr34
	RO3agRUER154/2tGtKLqaNIDgiNZbOix7UxBPG/XIY9gS43krJm8XEgYtyLnDKDfloxCFX/qt1f
	mEBUiBqBNfyfKdxszkTAtLHXiLdnmOQs9nyaDonCiZOcCHPySvF0cmlBYay1pr4SslswWk46nBf
	s53noda5H38te65KAtUxGZ1TIr7R/F1EQFVEPnmNyRtXEoyq+UOQMd9CjKfTFkrOM62z/mbo01O
	M7Lo4XDO0UKrS9HbAqDXj/q3+CXg==
X-Received: by 2002:a05:6000:29c9:b0:4a4:4229:c3a2 with SMTP id ffacd0b85a97d-4e0453c741emr1407214f8f.11.1796777560382;
        Tue, 08 Dec 2026 16:52:40 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm2856613f8f.2.2026.12.08.16.52.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 16:52:40 -0800 (PST)
From: =?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
To: mkp@kernel.org,
	sagi@grimberg.me,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	=?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
Subject: [PATCH 0/3] scsi: target: iscsi: fix Text continuation handling
Date: Wed,  9 Dec 2026 00:52:33 +0000
Message-ID: <20261209005237.41766-1-tomas@solveintelligence.com>
X-Mailer: git-send-email 2.50.1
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

A Text Request with a valid Target Transfer Tag continues a SendTargets
response that did not fit into one Text Response.  The target matches
it to a command by Initiator Task Tag alone, and that goes wrong in
more than one way.  This series fixes the ones I could reproduce:

  1/3  The request is accepted for any command with that tag, in any
       state, and also a second time for the same part.  A discovery
       session, which needs no authentication by default, can use this
       to make the TX thread free a Text command twice, or use it after
       it has been freed.  Checking the opcode and the Target Transfer
       Tag does not prevent that; the state of the command has to be
       checked as well.

  2/3  An initiator that follows the protocol crashes the TX thread when
       the reply to SendTargets=<name> needs more than one part, because
       the text of the request is freed when it is continued.

  3/3  Every continued part leaks the buffer of the previous one.

Patch 1 overlaps with James Sawyer's "reject Text data on a
continuation request" [1], and it tries to take into account what the
Sashiko reviews said about that patch and about two of Andrew
Stellman's [2][3][4].  The command that was looked up is never turned
into a Reject, and a request that does not qualify is handled like one
with an unknown Initiator Task Tag: a Reject from a new command, and
the connection is dropped, so no data segment is left unread.

Tested on mainline a881f0a88e12 and with the series applied to 7.3.8,
arm64 under QEMU, iSCSI over TCP, with KASAN and with a non-debug
configuration:

 - The reproducers for patches 1 and 2 trigger without the series and
   no longer do with it.
 - SendTargets=All and SendTargets=<name> complete in one part and in
   several (12 targets, one of them with 24 portals,
   MaxRecvDataSegmentLength=512), and SendTargets=All returns the same
   bytes as before the series.
 - 3000 SendTargets=All exchanges of five parts each grow kmalloc-512
   by 12012 objects without the series and by none with it.
 - About 20000 sessions sending a random mix of valid and invalid Text
   Requests (15500 of them against KASAN kernels), and 13 minutes of a
   protocol fuzzer in three guests (about 6500 tests, 60000 PDUs), left
   nothing in the kernel log with the series.  Without it the same mix
   triggers the double free of patch 1 within seconds.

isert and cxgbit are compile-tested only (W=1, no new warnings).

Not addressed: when a target has several portals, the later parts of a
split reply repeat entries that an earlier part already carried, as far
as I can tell because iscsit_build_sendtargets_response() subtracts the
TargetName line from skip_bytes once per portal.  The series does not
change that.

The reproducer for patch 1 goes to the maintainers separately.

I used an AI assistant (Claude) to find and analyze these problems, to
write the patches and to run the tests above.

[1] https://lore.kernel.org/r/20261203-iscsi-text-double-listadd-v3-1-75dd3ef9ce30@jamessawyer.co.uk
[2] https://lore.kernel.org/r/sashiko-outbox-247965@kernel.org
[3] https://lore.kernel.org/r/sashiko-outbox-246280@kernel.org
[4] https://lore.kernel.org/r/sashiko-outbox-250522@kernel.org

Tomás Perestrelo (3):
  scsi: target: iscsi: only continue a Text command that is waiting for
    it
  scsi: target: iscsi: keep the SendTargets key across Text
    continuations
  scsi: target: iscsi: free the previous part of a SendTargets response

 drivers/infiniband/ulp/isert/ib_isert.c     |  8 ++---
 drivers/target/iscsi/cxgbit/cxgbit_target.c |  2 +-
 drivers/target/iscsi/iscsi_target.c         | 24 ++++++++-----
 drivers/target/iscsi/iscsi_target_util.c    | 39 +++++++++++++++++++++
 include/target/iscsi/iscsi_target_core.h    |  2 ++
 5 files changed, 61 insertions(+), 14 deletions(-)

-- 
2.47.3


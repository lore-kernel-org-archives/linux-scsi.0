Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410826;
	b=rpp4Wfa5sFjWkxq5rAA48XnSXCSntBoAQGhwmXAVAEJZk63zmEYY8HxKX6mLvsP8Vqmi
	 vppzUEqCnTVQjTkCRydRDD2AP8BCmqlabVuylcC53fGmknXAN6orgUXThrFHOiQ8Ue4FL
	 u385CYdIp7kBoRxdv3AZdtDs+rn3fChK1rRPvllKdpvfOMG/9uFy9a7ydOpCNu0hRLKol
	 1MZZ3dx/AIOuJRQcnGDW0+ZnDg7Hfh/38IizGz92PsgVuhgqkyvvNlQpTjSsnyZZthF17
	 3b3qJbDeyRIFBawlYdgEtArsaD5lvfemASBTtP4WAb3fcFfuMCtC1CI03TwLMAwBsng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ncHw/MDJ1V0wVUGyl643Y7TIB6mELg2NVgFY+Q4kmZ0=;
	b=n2CTMHeQcrCSZjs5QacI46VWPVBsKS9dq8ZchMoBDQJtVpqUF1svD+ffACoHJZzQlVYS
	 xQ5WN5HgurykA2XARoRP2EiQt0NE8IEBWCL0KjqG1TfCTJjiDqUBT1FSAsXsXRI3y9H2h
	 Sgd5Bq77s3Jl365WHEIvNU9Y7nDfFDVSYNeFpQho3EoxZcE+RiD3ehTLXYp/Js4L6TggZ
	 Fge0RnE3rBl8sNNitkiz3RCBEDi/xXUZ+cJAi6qh7IzjXlfaIBpGkuLnRw7ZLY/nmNcsA
	 AOW87E2KrW/qQwx60Pv4E14onvSFZO4S6iSETFbCEo0lWddh6R+/bfDJbR19m2R8ANg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YO3+U48M;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659B9606A320
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 08:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 659B9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YO3+U48M
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1726605a91.1
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 00:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797410826; x=1798015626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ncHw/MDJ1V0wVUGyl643Y7TIB6mELg2NVgFY+Q4kmZ0=;
        b=YO3+U48MU+0tIfTa63DNHrZcZWjOYH9QJgypeDFDwqkTYhCVG3WqahvRLdqZPOrXXc
         d8/1B4DA6DRJkNg4iDUGt3CQliBY9MFOskWq5jeohmzKGAXAz33cHMpSahT7uCwhAl4i
         QZhBxTtHFGPt8DkG32z+SGZkBdVp0e4BgYjQXykE0nxsiE6IF1jS2pxH2B6Y/EJh1dI9
         sR260u6yVxHlNrQKJclBsp8c3AX7zKYir7eLfI27zisn3Ov3R3tRuJYsOy1JZYE34fdF
         z5w3265ynk6gNhgvPwjFMsURwCi00O2fTDcFFAYuvRqlqSwOD7YGfmmK7zPWNxsjMQ5i
         Mscw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410826; x=1798015626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ncHw/MDJ1V0wVUGyl643Y7TIB6mELg2NVgFY+Q4kmZ0=;
        b=jB1K7QUT95iyKEtnlkzhF3Q4cvPlj/yUPTQz6y7XiLRkzkG73R+gl1/gkgrCP8WYse
         wYgAeSdfg1R1C3QoSzRarz6ui1JpPkJI/A/1l9hxvYaPnB/y8rWN0RWVWHXM3ic5UMTJ
         GAJ8knmc9hy23sufwPQWBpRHY3y16+a4oA6MMIpvpR27feCJIQbhXjVA8n0hHrc6FDSJ
         XArMMhz1X2KWgclmGq/sAE+CHZX/NtZ2UuAgrrI65+m4FeUmKzUKXA5Gm96LJknlAN3b
         cFimxHlCFcDS1OFaMHm5iUnn2BU3TZW5DuC7wNU9egLBZk1HLYhd96sHbrqoAkfgq7BU
         qMHw==
X-Gm-Message-State: AB4q+uFb489DH3HvD+teIcN8gHTgWokh76BOnR+aZgkY/PoV/EByhayF
	I3wfhsVKfWlMC8D1ULfu6B6a9v8UCX+mZ2YklrUi7+nBW71Agd5Te8Q/
X-Gm-Gg: AZFdTZfQLvCsEKV09ZTJu7NxJbjWZband2YBHwiImrxhbEYM+FVRFpY1FZTcm//hBIz
	mJg1MCbpohTApkGDZC1fqg5PLgVt3qAHhGOtqZ4UGwlZEWBPcice2VJRWY80XiEiqEeeeS4uU+d
	TJaw8Sfih0tyhgSsTh2tIjJY6DhCNfahc9MA11pkPlMiOjm83BFINCqrFOts2TwUDKUrEU8sE66
	GRHhMuJ8kUi6M4Q+1yun5XI1WHmT6fkx7JKWnEaEuinpUc7J9me8LUXml9otmSNpkszxmuOR1Rb
	XgHE8kDrrzLUEKbglQmbk8r/2ktmfRCOhzDu1AstMn0K12scXVj7dWaMLfU1Lb+xQTQ4gp1d0H/
	wZgX9RyXvf81ekWvq3VdZOZJl7LeofwWBfk2VjRzXoGcIHaL58/TeRaHcN92b63bjp2QhCv09mW
	zByKVmOBdLla9ijBeXfjukd1B2Dk6rlmbk/EdBl/1h486kYFuaBWzTucpkSk6QrV+Y9qFO48uMN
	6ShLf17CkTo/xS9GWShnMx4MHvj0wTetWkAbsDblfhFthsoMksFxhhFc3QY5zG9v947pM91i8dN
	8m5DrCKrxXbqK9JRsLeAhu7hH3EDp7s2wI2xy8cNp10ZiY8IgiocmAj94p2qpAnrF77/WyaAeHy
	G3YBoXpJtvuyvuORpsYIViaOzqNdvpwJF0fjihFS2Xt+SgG+XP272GVpmFwNnvsylat6USEwvbO
	0nLrPfAMhm9TmXnKZuAo1P7vGvZvGK+M4q5XSXv6oUxdntwEKFDypXXhIxtiAPHxD1
X-Received: by 2002:a17:90b:33c1:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3b94d18e50bmr759553a91.30.1797410825603;
        Wed, 16 Dec 2026 00:47:05 -0800 (PST)
Received: from end ([113.199.228.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm8636643a91.5.2026.12.16.00.47.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 00:47:05 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH] scsi: target: core: Fix use-after-free in all registrants PREEMPT
Date: Wed, 16 Dec 2026 19:46:59 +1100
Message-ID: <20261216084659.38871-1-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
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

With an All Registrants reservation held, a PERSISTENT RESERVE OUT
PREEMPT with a zero SERVICE ACTION RESERVATION KEY makes
core_scsi3_emulate_pro_preempt() remove every registration except the
one of the I_T nexus that sent the command. The registration of the
reservation holder is freed along with the others, but
dev->dev_pr_res_holder still points to it.

__core_scsi3_complete_pro_preempt() then does the implicit release of
the old reservation through dev->dev_pr_res_holder, and reads and
writes the freed registration:

  BUG: KASAN: slab-use-after-free in __core_scsi3_complete_pro_preempt.isra.0+0x460/0x49c
  Read of size 1 at addr ffff000012601c28 by task iscsi_trx/128
  Call trace:
   __core_scsi3_complete_pro_preempt.isra.0+0x460/0x49c
   core_scsi3_emulate_pro_preempt+0xbcc/0x1140
   target_scsi3_emulate_pr_out+0xfb0/0x1d5c
   ...
  Freed by task 128:
   kmem_cache_free+0xe4/0x41c
   __core_scsi3_free_registration+0x3b4/0x460
   core_scsi3_emulate_pro_preempt+0x334/0x1140
   target_scsi3_emulate_pr_out+0xfb0/0x1d5c

PREEMPT AND ABORT is not affected, because there the preempted
registrations are only freed after the new reservation is in place.

Release the reservation before the holder's registration is freed. This
is the same order the path for a key that matches the holder already
uses. __core_scsi3_complete_pro_preempt() then finds no holder and only
establishes the new reservation.

The problem was found with Claude, an AI coding assistant, which ran a
PERSISTENT RESERVE OUT fuzzer against a KASAN kernel. It also helped
write the fix and this changelog.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
Tested on v7.4-rc7 (arm64, KASAN) against a fileio LUN: the report is
gone for both Write Exclusive and Exclusive Access All Registrants, and
READ KEYS / READ RESERVATION after the PREEMPT show the expected holder,
type and generation. PREEMPT AND ABORT behaves as before. I can send the
reproducer off-list.

 drivers/target/target_core_pr.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a32876610..563ddfafb886 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -2994,6 +2994,14 @@ core_scsi3_emulate_pro_preempt(struct se_cmd *cmd, int type, int scope, u64 res_
 
 				pr_reg_nacl = pr_reg->pr_reg_nacl;
 				pr_res_mapped_lun = pr_reg->pr_res_mapped_lun;
+				/*
+				 * Do the implicit release before the holder's
+				 * registration is freed, so dev_pr_res_holder
+				 * never points to freed memory.
+				 */
+				if (pr_reg == dev->dev_pr_res_holder)
+					__core_scsi3_complete_pro_release(dev, pr_reg_nacl,
+									  pr_reg, 0, 0);
 				__core_scsi3_free_registration(dev, pr_reg,
 					(preempt_type == PREEMPT_AND_ABORT) ? &preempt_and_abort_list :
 						NULL, 0);

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485557;
	b=ji1ThcOF/ZTqpMkHU6vQlChH6RvmLRdfyhsCtHF57HoEazfgp2qfrkmcJtpXwJ2kGfxN
	 HMArkJu7ruBU/sgtfHs3LekWaigpAxVAwH4w7tCk9d3k3ooYyE2NjgfWCMa0MYcJZSQOT
	 qiKjRPoSkBD1/FEwhLzUvWMcbTCQcdygF/uyGtovSN3WYAh2XqcfBUNCeRBNbZ+hHAxZG
	 KWpFRpvJkQJVVAsLO95/Gjwx0vSnIznDgKcDi4vl6WHMWJ2cKY6EyeTvQZJMUxiP2sV+u
	 aey3acPvtsF4gWhJ2LixS9fcQZFixkALIxPqCjjns/vqN05zebqmcmCiIOJ9yD9m+Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DWjLevA9OOn1XkanS+/q6csxP2uIO9vFbok/ZrP8aZ0=;
	b=TStBOV7teZunUkciADk0qjsMDQkAoVej96TYpMYS+eTpOzkFvER9TDkm2Jmq8fuGVtOX
	 UKMBH5ciyOM3PwDzp7gdhakGxSrLwV+qVeUQDoHPL2HgWvr1hd3dzdO2kNmHy4Is0S+mb
	 /rbOjT2S4bBj/Q3l+q20fx4f78vGgV2mqEvuPfdzqL0FZ/KFubfj9jhrV7C+R9DS6eVj8
	 e1bGo4Ac6IY2PPjk1hEshkoevHgKSVqQ1fku0Z7tdEQctclaKbFjosihBc0f7Ayfbi0BQ
	 ZSlHNQsCuS1Ao3uHHIjDqsWS8+XHWoqDYw/sdyCb0Rbo3zBRksJy0SfyYtS67ijsokA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjqtC039;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40677606A322
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 05:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40677606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjqtC039
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2dca7d39so527901eec.0
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 21:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797485555; x=1798090355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DWjLevA9OOn1XkanS+/q6csxP2uIO9vFbok/ZrP8aZ0=;
        b=MjqtC039D5XaqkOAs6EmPQYRI+KrlIDLbpxi25TxPqofjb5+TQqZNHyaZDhYR5p5YE
         Lki49hI0czbt1YJ8YENWouS99jFAy8jroQT2NlrPJPZfKZqIy+6kOI1fBUGeix/nhacw
         iJkrAtBuDdhBTrw3bx8GUcEM5VJv9zI+cF+S6b89E4kHYawzp2tW3oZbko5HQEvGfHe3
         8tY17iqpJMWK3NkIqhPXdgUON3wy8I94FMrnFqvi5iJarvoO591mIQlFRWX6m3zffW3E
         F6N8LF75NeBO15A0cD256v7LGnyND66NnR4aBc/Kw7iQiRczUYYcsD0YB+ctYNPJfTiz
         NLWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485555; x=1798090355;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWjLevA9OOn1XkanS+/q6csxP2uIO9vFbok/ZrP8aZ0=;
        b=L6vwJ8Dwr2G8oCUUhaQ51PCQFvgwHFcmYkW+A/gieFhO7lhXoZOBHeIByt1KqDIg6/
         Uf4KlpIDcDGjaGMmrDLoqjdIGX8LQ1058zbKL37XrD2MM0p0zqkTkIG00/1rKLF/8lsK
         S9Fd+cedgHbcCLk1VOrdvFSu2vtEagSR6k2r52BTIfBm1LAMFsUCCFdwZIHMgJGPqYBr
         IBoFN/2Ie4BsgYSaG9K/ACsckyOXuKzUEQ8WZ/ELl29c93RFTK8yOHk+jQoaW98OeE6A
         veCSERoL2fbRtZuEnZSeDWic5qJWnJaA20YLh077dK0R0VtmNK68JFb5xpfQSGzoFrp3
         jwTA==
X-Forwarded-Encrypted: i=1; AL+hErEDS0ut0ORIbN3bUsiwQt3xuk3b/UT6I7Fu8w8CRpJFALJTYhwwmb3oiNUW7jDxrLnsMUSCwbAv1C+5@vger.kernel.org
X-Gm-Message-State: AB4q+uFeStheEBSbjqTQR8lPRuY2thJ4octgOzAlVVi5pb4EofllRigo
	eXM2o7kckjXa6ulmpjwCjU9WRo4tx2OfrhytXFpdvJRjxlgS/jxuT7Se
X-Gm-Gg: AZFdTZeZGRCYSXP310AjvLAaDUe3VtoRdh73WWbILVQh9/efLmHYVqXqFROcFvv0Drl
	jzbkVm4YZ3YcJf4cxQrKGIdIaBKPBffOgJ3dBW6N9Rbr3MAEMU4Uju6Y3N2BmxTu2H0fkdEUDVc
	ktkYzmkU5fAItqsRNc1K6HJYQCMFzlJ1FQYpfflzlSfWUOrhcDBa1CjYWs/jpx/15iuFyTw4Jtl
	SPo4S+ON/9qyFH9PlTRoduYC8ev+Ah07uovvsQK6UG4iyq3fQdcTNIcBObSNrEmg/6xvu0ztt5d
	kqh2HA/3o0UsAG32ExYpYZFJSbs1jAagZEc5UggwHOOhH76NhaxpRsDDxhGZDkZzSqbDtyR6POh
	eHtiEoTbXAFnVJr7Fhbg6iRkckNzNHjA8Ec1CAOBQDnRXt9rMGczQosOqJFeh7tR5sZCN+6UHep
	NYxVeAiA7XL1ijIQirXBuna5w7x0ghGV9gDGtYa1ak7MCI978WhaRaChBFexJOg6rrNDz1eGHZO
	nizghLO0kPMShLPVDYVEhkNKtbaQ05QEQdyi1EnPivNwX76ycgyJkTBBPTn0X69c9eMiKHl9Xaq
	mtIT9mL1zY6I4J8yXWj6OP9dQU3zLypXcs9eDKjmb/0atczb7DkTwaiLXYHikEpkw+ojFNhAhP3
	73HvnNkuJ0WZNEpdHWw2yYfppsIhRTHBNOUGrTHA=
X-Received: by 2002:a05:7301:6783:b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-38a7265e002mr796717eec.28.1797485554951;
        Wed, 16 Dec 2026 21:32:34 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3cf81sm16653308eec.20.2026.12.16.21.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:32:34 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 0/2] scsi: target: core: Check the I_T nexus registration for non-holders
Date: Thu, 17 Dec 2026 02:31:17 -0300
Message-ID: <362d9b46-7a57-41e6-baf8-d281479beced@gmail.com>
In-Reply-To: <2d7f0a3b-b11b-4787-aea3-b4aabdc0f495@gmail.com>
References: <2d7f0a3b-b11b-4787-aea3-b4aabdc0f495@gmail.com>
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

core_scsi3_pr_seq_non_holder() reads DEF_PR_REG_ACTIVE, a per-ACL and
per-LUN flag, to decide whether a non-holder I_T nexus is registered.
All sessions of one initiator share that flag, so with iSCSI an
unregistered session of a registered initiator gets the access of a
registrant, and a registered session loses it when another session of
its initiator unregisters. Patch 1 looks the registration up per I_T
nexus; patch 2 removes the flag, which nothing reads after patch 1.

Patch 1 is for stable and depends on commit fb8fd1da808f ("scsi: target:
core: Compare all six ISID bytes when identifying a nexus"), as noted in
its Cc: stable tag. Patch 2 is a cleanup and not meant for stable.

Changes in v2:
- Patch 1: replace the core_scsi3_locate_pr_reg() call with
  core_scsi3_nexus_registered(), which walks the registration list under
  registration_lock and compares the binary ISID (pr_reg_bin_isid against
  sess_bin_isid, as target_scsi3_pr_reservation_check() already does for
  the holder). It does not build the ISID text, use strcmp() or take a
  pr_res_holders reference.
- Patch 1: look the registration up only in the branches of the access
  check that read it, so INQUIRY, TEST UNIT READY, PERSISTENT RESERVE IN,
  REGISTER and the like under a reservation no longer walk the list.
- Patch 1: the comment no longer describes DEF_PR_REG_ACTIVE as current
  state; the reproduction text says which READ(10) results were wrong
  (types 6 and 8 only).
- New patch 2: remove DEF_PR_REG_ACTIVE and se_dev_entry->deve_flags,
  which are write-only after patch 1.
- All of the above from the sashiko review of v1:
  https://sashiko.dev/#/patchset/2d7f0a3b-b11b-4787-aea3-b4aabdc0f495@gmail.com

v1: https://lore.kernel.org/all/2d7f0a3b-b11b-4787-aea3-b4aabdc0f495@gmail.com/

The binary compare in core_scsi3_nexus_registered() gives the same
answer as the strcmp() of the ISID text in __core_scsi3_locate_pr_reg()
for every ISID the kernel produces: iSCSI sessions print the six ISID
bytes as twelve lower-case hex digits, and TransportID ISIDs are folded
to lower case. It differs only for an ISID written in upper or mixed case in
hand-edited APTPL metadata, and for a TransportID whose ISID field is
empty against a session whose ISID is all zeros; in both cases it agrees
with the binary compare that already identifies the holder.

Tested on v6.12.113 with fb8fd1da808f backported, open-iscsi against a
ramdisk LUN, with the different-initiator matrix from v1 (types 1, 3 and
5 to 8, holder A plus sessions B1 and B2 of a second initiator name) and
the same-initiator suite: results are identical to v1, with patch 1
alone and with both patches. drivers/target compiles with W=1 and no
new warnings after each patch.

Cost, VM over a virtual NIC to a ramdisk LUN, 4k random I/O at iodepth
32 from a registered non-holder under a Write Exclusive, Registrants Only
reservation, 3 runs of 30 s (IOPS mean, min-max):

                       randread               randwrite
  bit (before fix)     50441 (47991-52569)    54678 (54494-54872)
  v1                   50363 (48953-51734)    54414 (53953-54934)
  v2                   51193 (47651-53026)    52875 (50840-55554)

These do not resolve the difference; run-to-run noise is several
percent. Time spent in target_check_reservation() per command, measured
with a bpftrace kprobe/kretprobe pair over about 1.9 million commands
(the average includes the probe overhead, so only the differences
matter), two runs each:

  bit (before fix)     804 / 782 ns
  v1                  1158 / 1211 ns
  v2                   834 / 844 ns

So v2 costs about 50 ns per command over the old flag test in this
setup with two registrations, where v1 cost about 390 ns.

Ciro Iriarte (2):
  scsi: target: core: Check the I_T nexus registration for non-holders
  scsi: target: core: Remove DEF_PR_REG_ACTIVE

 drivers/target/target_core_device.c |  1 -
 drivers/target/target_core_pr.c     | 99 ++++++++++++++++-------------
 include/target/target_core_base.h   |  2 -
 3 files changed, 56 insertions(+), 46 deletions(-)

-- 
2.55.0


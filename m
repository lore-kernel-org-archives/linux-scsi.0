Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785279;
	b=QhR9Cj9GP8EDTGnCzvW+a+qH8YyfcOFSywQkX3U9hmfavIciLDw8xj22BU7F7FDVKLHI
	 zFyfCwntejWSN/w6HI77ZC/p6Po0L1gLAIRT/10QughX7Oaerx3a04CMNzRSsKo2cOqrC
	 +GJ703LGbsMvI/SH0JH7aKDWqszio88VohtpnXpPLTT4q9rpvrXBQ4ZHmywfqwrpSFxNF
	 r57vPURKbHBWIShUD1RYTd0kuHJVcocmPOFDX8zCwWCeT/FP6n1YUyw5+aSCcu1TqvciL
	 /UUuPSJxV7v0TfDrqoLs52scWf75Ush2Uuk2BIoFncc9Pujqjdm7h8W6Q+8l36HktRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UA6n2xQKlMIkto1oRe+TKGSTPvzIhe0Mm2OO+uhDnnA=;
	b=IkmSXpGALFWHh9RMFjNEbO2p/FMGVRm8wNL1H3wUf0Ymfr5DI2m3Ftv+N66mfwn4LHxu
	 DsduBtTPErbNc1wCjOFQET6OBKWeJWuOLI0F/ddW32MKhahuB/Ql3oaZzpyRBCOPNLGZE
	 HLb0qmHV5o8alxm/J6HJnVRoZxW/OfeiD6lY/yAYJ1YJHSylg4Rm2ujkL2N3CD+oDjn0J
	 cDvDhbDN7k7AZOtnnYMZD/shGl9RlJ/2SybgYXjAakmtnjnvcp5ouV2FhEN2yOidwxbeS
	 rEBZJA9nQkp33IoaqHy4nNRW1k9zlEYk79ryw85YBpfZjLsZoYoYnL5r7f0hOW+HEYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=Cv3Rmqk0;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0BC606A32D
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 03:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E0BC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=Cv3Rmqk0
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e09aa5264so262005f8f.2
        for <linux-scsi@vger.kernel.org>; Tue, 08 Dec 2026 19:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796785277; x=1797390077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UA6n2xQKlMIkto1oRe+TKGSTPvzIhe0Mm2OO+uhDnnA=;
        b=Cv3Rmqk0QcIvP5MmFPaJINJO04zCzOyLzltVyMtP7pdGzsatJB7Mvg6cjlEyi52pOL
         aXwUACepu/gESS8aTHj8ax3+KIa9wqGJr3MFehUCW8/rV6ImPT59F/kaKAKUX8KI+s2w
         uBJnwurG7kN1zMMMxeNEZmrUUcP6DnV8Dl4fVxM7K/PR8Z2PdJa9jLBGNj2sUKYZfWMc
         9W4VQ55E2l8+HG/TRjbowtEurbK85OiKUK5E07FEWx8fkwfKdQAtT/qWU0atFAfmGG7W
         qAVy0b1pL5KMtQEmLvTTivx2MClO5e3mlT1qft0OfZSEiA8QEUwJzSaZkuWcg2PGM4e9
         W1Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785277; x=1797390077;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UA6n2xQKlMIkto1oRe+TKGSTPvzIhe0Mm2OO+uhDnnA=;
        b=aybh/ovQFMVO4OX3KstWWTRyfRwiJUGmrPSvoIlQzv9iCnRlR9cpj+1Nd5YOn2Da0l
         IQPgsa0yLhKpSeLpa2p8DVu9cZ0UvVK/9H0Jqf7TwXbN2jwI/KOnENHumcYFg8vdbJka
         3kHeejDs6kVkP8g4QRccjkyZKnTiHqWmarjlSuO1pPVPA+RjSPeVivmHYl6gWVvRU8lW
         x4ZuKqqENNd4XKzaZW2HA9xCX3V849k+Bwug0OdKIw93j0Bu32O2seNbXz9Bg1OerlYV
         2nljc2pn5hyu+Mg1xI4Y6xyoOnmgBo5Id15ByZBYaRycNKOZeSm/jFxTN7l4rX+Qyx5N
         W7Bg==
X-Gm-Message-State: AB4q+uE47AsvbIXOYTslKnFiYGvKefuNf0WiaspHk+Co8kbHvLd+pR49
	0s9fPTkepw+JfZiZ0+u+KLaDn4JAly0/+EZbIfkp7lSxHYr23zMGttypFHujR4idVUw=
X-Gm-Gg: AZFdTZf7iQ8XkijGxSqz+1XHVDBpY90l/xssHGikQRB4b8tppBJOJ04XMpcazm6tmg6
	4VoW/lFU+QK3eYupUiMyPdQW6jiqa917V1D9/WWiBPnmOfSN3ZHnF4H7/HgjFr21LLXMEaEWDWX
	NHB338HesDqiUPL6GbdXUxP90VBKeALprF6bPFmby7OFgBVk63pJUWOoWvadOL4DwIbmcoACJup
	XXqlECT+7kMazxSqzvh4DuTbp7UMvH2VvNLprEgZHJF0K/yib2WNCzP6rcm/wIZl41bw1b1qvfH
	PX3UIQ2n9ZG4xat7+XkTS2uTLp1Vv4H3Y3ywuA25LIlo4hMGfcYSICKnhQHKfWz+FQykaumBRL0
	o9AZOMSkWxyTQjYJ3j/IyZx5VUKY5oiKUfWlrKOXZ/D5ehV2K4DsNSd7xv/4d6b1D52ChY2a+YA
	DMw+rMNN9qbG+qHbmyY2hcFfJJ1vYqLjCyThHxJmm2IQc5yUvTHINQ+toelLM1jIjR4UdlpTEeo
	mJPOuLK98oT0k80Nra0Gw9Mu4ThPBxw3XgU9VpZb35qJbE/GleqWvuWuqzzVzucTS/zf4Mr0A2j
	4efKoLq2IM5e6YJMkdn3JEiAmr+wyVehq1jlh0GqkWEU3n6LX2h1XjHxtFpBw70sKD9XjBdiS/L
	dUo6o80WMWLS+nLFaVCE7qnnborYM2PZXEcdRHPL6neAq/K4zxfueJYXTTXefMZKVwzB6bL19q2
	H1CpkeyuUcm3Zln25LuKXVHu1glA==
X-Received: by 2002:a05:6000:40c8:b0:498:1a65:50ce with SMTP id ffacd0b85a97d-4e0466ffd73mr2653652f8f.22.1796785276658;
        Tue, 08 Dec 2026 19:01:16 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671642sm2846664f8f.26.2026.12.08.19.01.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 19:01:16 -0800 (PST)
From: =?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
To: mkp@kernel.org,
	sagi@grimberg.me,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	=?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
Subject: [PATCH v2 0/3] scsi: target: iscsi: fix Text continuation handling
Date: Wed,  9 Dec 2026 02:55:39 +0000
Message-ID: <20261209025542.89773-1-tomas@solveintelligence.com>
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
       it has been freed.

  2/3  An initiator that follows the protocol crashes the TX thread when
       the reply to SendTargets=<name> needs more than one part, because
       the text of the request is freed when it is continued.

  3/3  Every continued part leaks the buffer of the previous one.

Changes in v2, after the Sashiko review of v1:

 - Patch 1 no longer requires ISTATE_SENT_STATUS.  The TX thread sets
   that state only after the part has been sent, and isert only in its
   completion work, so a request arriving earlier was rejected: on TCP
   the connection was dropped, on iSER the request was dropped without
   a reply.  A part is now marked ready to be continued when it is
   built (ICF_TEXT_CONT_READY), a claim is recorded with
   ICF_TEXT_CONT_CLAIMED, and a claimed command is not moved to
   ISTATE_SENT_STATUS after the send.  With a test-only msleep(200)
   between the send and that update, v1 rejected a well-behaved
   initiator's request over TCP and v2 completed the exchange.

 - isert set ISTATE_SENT_STATUS, without istate_lock, before the part
   had been unmapped, so the next part could be built and mapped over
   it, and patch 3 could free the mapped buffer.  isert now builds the
   next part, and frees a command on ISTATE_REMOVE, only after the
   completion of the previous part has unmapped it, and handles that
   completion as a Text Response even if a claim changed i_state.

 - Patch 1 also requires F=1 and C=0, so that iscsit_setup_text_cmd()
   cannot turn the live command into a Reject.

Tested on mainline a881f0a88e12, arm64 under QEMU, with KASAN and with
a non-debug configuration with SLAB_FREELIST_HARDENED, LIST_HARDENED
and INIT_ON_ALLOC_DEFAULT_ON:

 - The reproducers for patches 1 and 2 trigger without the series and
   no longer do with it.
 - Over TCP, SendTargets=All and SendTargets=<name> complete in one
   part and in several (12 targets, one of them with 24 portals,
   MaxRecvDataSegmentLength=512), also with the msleep() above.
 - iSER over soft-RoCE (rdma_rxe, open-iscsi in the same guest, KASAN):
   33 of 35 discoveries returned all 57 records in five parts.  In the
   other two the initiator timed out although the target had sent the
   parts it asked for and their sends had completed; v1 showed the
   same.
 - W=1 builds of drivers/target/iscsi/ (cxgbit included) and
   drivers/infiniband/ulp/isert/ add no warnings.  cxgbit is
   compile-tested only.

Not addressed: when a target has several portals, the later parts of a
split reply repeat entries that an earlier part already carried, as far
as I can tell because iscsit_build_sendtargets_response() subtracts the
TargetName line from skip_bytes once per portal.

The reproducer for patch 1 went to the maintainers separately.

I used an AI assistant (Claude) to find and analyze these problems, to
write the patches and to run the tests above.

v1: https://lore.kernel.org/r/20261209005237.41766-1-tomas@solveintelligence.com

Tomás Perestrelo (3):
  scsi: target: iscsi: only continue a Text command that is waiting for
    it
  scsi: target: iscsi: keep the SendTargets key across Text
    continuations
  scsi: target: iscsi: free the previous part of a SendTargets response

 drivers/infiniband/ulp/isert/ib_isert.c     | 65 ++++++++++++++++++---
 drivers/infiniband/ulp/isert/ib_isert.h     |  2 +
 drivers/target/iscsi/cxgbit/cxgbit_target.c |  2 +-
 drivers/target/iscsi/iscsi_target.c         | 43 ++++++++++----
 drivers/target/iscsi/iscsi_target_util.c    | 49 ++++++++++++++++
 include/target/iscsi/iscsi_target_core.h    |  4 ++
 6 files changed, 147 insertions(+), 18 deletions(-)

-- 
2.47.3


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893907;
	b=XcoefTLfjJlgMxX3EnDSZh2IJllNn1ELV7zUo5PKmy4yqx6+oXcizIDspdzYYmukDVA1
	 kBk+BlT1aMGRKm6pKu/21+RxbycxLwBphHNyBC1NF0cHLM1uWAODSeW/bvUGt6R0wPMOJ
	 4kEaGD66GIWp+6WEXg3P/Se2M3BCZbNifVzo0FwvPX8liw6qhJWvrzioen5x36oYC1nn5
	 Lfqj9Gutn/J0qSUNtrtwkY9Cex0dFOlaULkZowc4y1GBE0Ba5+2k0LOPEciOUwwZ1p374
	 R16fA7BTsWYrAgKcnLgZpRdQKZfhzXUj9pO1/kDftNt4hnr6LmB7xiInlw4j3hoIH1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893907;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pmcj5daXFL03Ixhg6FfuLMSp5I1uXL0Y2mPNS0mTnZw=;
	b=khuH14JZegjtqkKqGxkRtt+3C+rp47JUh9ayOQ0Pi0Ud7lOZteVPBlCyAEF5KX7Ouq1S
	 MtDwwR13mLVxBxK1ZQJFeNDFtcgzOtbqYLaglzEct0TsH/s4HW6huJlzu3LGda56mym0Q
	 zVCiF2xAXyudyUHIdnm2jwEW4duc+PbJc+obHH09ebB/NrJtBX9s0abXPGEgh+dzXMYV3
	 94/kPib3roOjYnzszwPPS/FtyPFo9SGdvq6QGDDERgX536zEE9B7GhO/yA5+d9gAUiUb2
	 cT16rd2MFPFDz0fjgspiyXKOBXPju4jwnM1sacU/x7E6j0QGW1SrL2dOCGppKJ1e03Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F40606A31A;
	Thu, 10 Dec 2026 09:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F40606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: b5f40fa8f47911f19a56ed5b684f684d-20261210
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:6d717f5d-f0e6-4754-89b7-6d7495b01ced,IP:0,U
	RL:0,TC:0,Content:-5,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:e3780f799372b525e8088d62a870123e,BulkI
	D:nil,BulkQuantity:0,SF:81|82|83|102|850|865|898,TC:nil,Content:0|15|50|99
	|100|102|151,EDM:5,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,CO
	L:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: b5f40fa8f47911f19a56ed5b684f684d-20261210
X-User: wangyibo@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <wangyibo@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 564762785; Thu, 10 Dec 2026 17:11:40 +0800
From: Wang Yibo <wangyibo@kylinos.cn>
To: Bart Van Assche <bvanassche@acm.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ming Lei <ming.lei@redhat.com>,
	David Gow <david@davidgow.net>,
	Keith Teeple <keithrteeple@gmail.com>,
	thanhnguyentuan2007 <thanhnguyentuan2007@gmail.com>,
	linux-block@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] lib/sbitmap: test that free() clears alloc_hint and ws
Date: Thu, 10 Dec 2026 17:11:37 +0800
Message-Id: <20261210091137.242559-1-wangyibo@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210090523.241907-1-wangyibo@kylinos.cn>
References: <20261210090523.241907-1-wangyibo@kylinos.cn>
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

Hi Bart,

Thank you very much for taking the time to review this patch in such
detail. All of your comments were correct, and I have addressed every
one of them in v4, which I am posting as a follow-up to this thread.

In particular, thanks for pointing out that the SCSI error-cleanup path
frees only once and relies on sbitmap_init_node() clearing alloc_hint on
its failure path, and for catching the bare commit hash in the commit
message. I have also added the sb.map, sbq.sb.alloc_hint and sbq.sb.map
checks you suggested, switched sbq.ws to KUNIT_EXPECT_NOT_NULL(), and
included the zero-depth poisoning test.

I really appreciate the careful review. Please let me know if anything
in v4 still needs adjustment.

Best regards,
Wang Yibo

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610097;
	b=ByetgKjT4+lPTMNaLpmRqAUzKHwLnH22Wx4ED0KONFWwRWFbohMnzohRkjuQJvwi3ByF
	 UzEZfFlnHycvKveYkXmYa0VA31EH2et2d7VWFUvWKMkP3EyvmdTU6wwsrXEQ+ngc2JlRJ
	 kdMLxQoLvd/m/0H+ARenghAI60twAsNUEZTtN8z+/u+MTY+EHa3G+mcS+PpOnLAX331xv
	 T19/bU9SfVen79MadUpBf7pzg8JGbchHb6tig/zT9kZ3a51d5oRtOPVqzt5jp5ExX5v/B
	 0HmzijRNPt3f13Ls3GptRAiK81xWEsTcWEwWP9j9RlHu5aArxgvzAQCPpZHBPdp71og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=QELx/9lqTmeeVF0M5TwdP6bD9GCCeACOQSLonX1MBmM=;
	b=KjNuS/lL5rYNjG2YmsMItUDAnzV9K3x9/5v3xeV6YU4mbBYIa0Bou7MuoUy0x7T6XKUB
	 TcZcN1xWjVZr3bi/ggtYCjy61Yrv6ZcnMW67GCi7iD5nISU87y74KaGsW7+gfYNmSkfaV
	 /R5NOJK5SblyNrebfc3HNuOefM1dZ6A/SeSrR1w+Bw4YwTdx8FllS2zNLHNnmb4UwBQ2u
	 tCgmopG57fx6yPsfZR7T2TdpkgpW0OP5jr7vd50Plj6h+sizXOyRW625J2L80eMfOY5/3
	 yIRucJbQQYQZsHUGK5V8xzD8YQrFBNku+Vjfi49UD/c1LyrRaRJTiyrnA0aJdmvuqQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XhFSxr2N;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814DA606A6A5
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 02:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 814DA606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XhFSxr2N
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67be9601f31so2157582d50.3
        for <linux-scsi@vger.kernel.org>; Sun, 06 Dec 2026 18:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796610095; x=1797214895; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QELx/9lqTmeeVF0M5TwdP6bD9GCCeACOQSLonX1MBmM=;
        b=XhFSxr2NNFyXaAk0udZrpObg/w4UUZuS3abprhDMuW2tNTdE+KIyphojRWSqu9Cz9Q
         PRJkjnoteUm5/w6Z9AxVc4p/8EXmMrCoqxo8hzSEYcoXcUfY+A3LbqAI3etZX1idwOGR
         +9E9lvb4IOzO8K4KENnUtKoZgrPaT3XABW8vs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610095; x=1797214895;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QELx/9lqTmeeVF0M5TwdP6bD9GCCeACOQSLonX1MBmM=;
        b=qaHkSbJHHoyrXwqXgAiHAaiq+H1nkp+28nDO4rUHY09rK3yMOu2neyC5t/j1i+n/UM
         edbv+8KEqvQhiFGdFQ0ue7ccCHVrNsK5jZVE/fgDE990etY0VXuQfz46FHO9EcK5Oskb
         xE8JY+KhKsm8udI2q1C/btzR/RmuSwAqYpJk5bw5nRUxKcPzyPCDNR7cBucm6b5kLGxM
         3fK1uX0NwAVD8mvmZaIimrC3wzsFhVqTTDKj7K9wKlMjoDqboSUZ1Q5tzTn/N5npx2y2
         UUeGF3EX6MxKULGoBEvJI2x7Chy90DUpliK+ChJ882SBgu/myjAZfBsNCFnSNp1eMbmq
         QKmw==
X-Forwarded-Encrypted: i=1; AL+hErG7y5tV1nviKJig4LNqWVdm5ZAjiablQf6WVxNKgTi0uztpdS1a9jtb2FEKAIAw1MC2VT2G2jf4DFT/@vger.kernel.org
X-Gm-Message-State: AB4q+uG1UGsUSqAQj4TgUl4agm0MKK/LJj895D+y5x8F7S0LUNfFKZMo
	/WI2QzkUymhF+gKhrE1mCL6qegEefKII+nnjCYRROTN0yN9M3z5ePWAIRo7WrqNJlYg=
X-Gm-Gg: AZFdTZffU2jtwhntonJQlW+fDlgy3M9rXIRcX2oesnSmmddTpTJ/nh76J412tvHgA8V
	j15/7LQk2/q312tXw1m7noDQYxahV0Wt4V/9zsKFe4m1wKDY4LMf8JvEkSDplATziFGJCKl0YlU
	5xeSzct8MMcuDRLOhJLsqU4ddJqoqR1H16i23Pym9EzQwuqwULaSjrmdg085jqyLqoQdpxvs8uf
	j6zvljqKBoEfe1OyY/GWxo5E6Gs09qXSuPO4xAY/xP7RNv8+pMZ8kJzY/7YotBnWL4ZUgVn7V8m
	1DDgnMkGGALektm3I67geeIFKRmx2ds0gk1KgFVk+4m6ei+w/FMuglxRduQs6usXU1xel+2CKB1
	xkFTLjoiRwq4pP0n6/udhxbIiO43WnN+q6O4rm5/R0EiDuyakDP/lv5Es7ISeJGdRwjuTzqaxmJ
	RE2a9Bill2aZe9u6NuGmLtHtq4ryg16dOVoKxtC2dTAW6LMH38w2p4eb7R1y+yn8OsY3tK2vg3y
	wHCxvMrQ0xyCXRmVABLucimQux5i6wzyITztQ6rBWq8RUPhL2dwLjOj5dzh4+ZY0SUFB0L7mxh2
	Ytua/zbKO1CN5IAAhsS28QplmmZq7EkIHGeMUeQ6n9V9IN5CyhgUoKIdd+Px0qyL66P+bBbCbFB
	3vz3J4psakVDd0spa8mvqsgrwCSUFf8UCpe6wgUZO4VyOMZSdVThMpDjFSSMYWaApilPOiJv49s
	c7E/uStrMGroDyItLp2QFlUZEqNqEl8pOPcV7tzrNqD7ysQkzgLPImSFO55z+GRI6CV8NSNv4o9
	hohzCTgRfFRXNeGdKYNbtA=
X-Received: by 2002:a05:690c:f94:b0:8b0:a432:5686 with SMTP id 00721157ae682-8b660d3d5a8mr31214217b3.44.1796610095371;
        Sun, 06 Dec 2026 18:21:35 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d567b0sm40460747b3.20.2026.12.06.18.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:21:34 -0800 (PST)
Date: Sun, 06 Dec 2026 18:21:32 -0800
Message-ID: <777c615e963231f6a126a2e5afd4a4677beb47b5.1796609223.git.chris@chrisdown.name>
In-Reply-To: <cover.1796609223.git.chris@chrisdown.name>
References: <cover.1796609223.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 4/4] scsi: sd: Fix truncation of WRITE SAME(10) requests
 that don't fit
To: "Martin K. Petersen" <mkp@kernel.org>,
    "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
Cc: Christoph Hellwig <hch@lst.de>,
    linux-scsi@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Bart Van Assche <bvanassche@acm.org>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

The modes and limits keep most requests that don't fit in WRITE SAME(10)
away from sd_setup_write_same10_cmnd(), but not all of them:

 - bio_check_eod() only checks against the partition, so after a disk
   shrinks to 2^32 blocks or fewer, a request to a partition that still
   ends above that is sent with its LBA truncated.
 - The block layer doesn't split a discard when max_discard_sectors is
   zero or below the discard granularity, so a large one is sent with
   its count truncated. A count of zero means "to the end of the disk"
   in SBC unless the device sets WSNZ.

Fail these with BLK_STS_TARGET instead, as sd already does for a discard
or write zeroes it can't send, so that multipath doesn't treat it as a
path failure. The block layer should split or refuse such discards
itself, but that is a separate fix.

Fixes: c98a0eb0e90d ("[SCSI] sd: Logical Block Provisioning update")
Fixes: e4b878371b85 ("sd: implement unmapping Write Zeroes")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/scsi/sd.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index 2de9757ea1fa..7f8dd1505151 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -1191,6 +1191,9 @@ static blk_status_t sd_setup_write_same10_cmnd(struct scsi_cmnd *cmd,
 	u32 data_len = sdp->sector_size;
 	blk_status_t ret;
 
+	if (lba > U32_MAX || nr_blocks > U16_MAX)
+		return BLK_STS_TARGET;
+
 	if (!sd_set_special_bvec(cmd, data_len))
 		return BLK_STS_RESOURCE;
 
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862015;
	b=rveQ9iYRF1j+3KS5UNjMWFn66QkPV25gyYy5p2hXBF/D/q71tTlpXA0/yyBNfeyDQuCo
	 5lao9Akkf1hdnfYU5bO7Q0CGuKgPBmwKm1qPFz4GjdihLE9wGfG/6u9+SDVYq5KfJMnPA
	 ayq/cOQcMtFQX20ekEwq3W0MP3qP11e4F9/naWNklrXrPeIwLN3f7tEgDq8NPHR0p9rCd
	 3MJIzgYnfv2grEYviBdylUrkALLqWEdcdMU0QJPAT3OOKbe/lfGrq7MAdZT9NyAMBG4m+
	 Q4wrduoKGfdnYPIpF4URSLma84ALh/A0MztugGjg+UxftNq+GAA/8kEa+ZNLQ49ylcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862015;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YpjQHIl6GiaVQQOSz5Pvt5GyHeB8NKWP/j5ZBeOIjxs=;
	b=vW4L6gNRMMJ4CGIpxiiU194YWIMStdvkhepEEy+3AujiNjNRkua0bwk9X3k2nJnsy1oM
	 5GBIPpuPasdWOGMLToNNR4zPpS5yZri1R+VUSjDupSmItLaiGDT6BwaOjSOMvLoN1jiZm
	 nJUOQ1uthqWCOEezCzWamRMcMuH6b/wT24O/QnKLc1z/WmLNArYXjzPdSa0zInu7JFCI+
	 L/hg4gfL4kgwPBSoHDVRRDUWuL6kIV4Z9S2814Pbv+uQ0wmfNOAMnOvJJuNidAk3wt4xW
	 4kgTSyPVHTK7vy0XQDYYINJT0LdKPN6cmRihjwd7OhRDd1yEUp5sCOrbxmsu0bLCWjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C+mkQXTg;
	arc=none smtp.remote-ip=91.218.175.176
Received: from mta0.migadu.com (out-176.mta0.migadu.com [91.218.175.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B84606A31A
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 14:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C+mkQXTg
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pb/RzWqo74O81GDDg/btNRab5sZFKi10Zk4fHuahVK4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797862012; v=1; x=1798466812;
 b=C+mkQXTgXA/CTHD1klJ8r1h9PmEcuaGGpgDqQDxGMrtK+2o5pbFc8qhH9O4fmO/QXtZp0VKr
 s1ChT77qrWhHLuaMJcirhQuDKWaErArbqPHn7sQnAoq/HVXA0pi5/jdqFEdXlcEQAuqmBjVInug
 6KNV3GZ0/9glYbr9/mJJXvTY=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3afd1bf526c42c86;
	Mon, 21 Dec 2026 14:06:52 +0000
X-Mizu-Trace-ID: 3afd1bf526c42c86
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: sashiko-bot@kernel.org
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	"Martin K. Petersen" <mkp@kernel.org>,
	Mike Christie <michael.christie@oracle.com>
Subject: Re: [PATCH 1/2] scsi: target: alua: Don't wait for a grace period when attaching a LUN
Date: Mon, 21 Dec 2026 09:06:46 -0500
Message-ID: <20261221140646.97710-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-207137@kernel.org>
References: <20261110-bug-target-alua-lun-gp-v1-1-127a46efdae9@linux.dev> <sashiko-outbox-207137@kernel.org>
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

+Cc Martin and Mike, so that the report below is not taken as a problem
with this patch.

On Tue, 10 Nov 2026 13:38:12 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found no new issues
> in this patch, but noticed 1 related pre-existing issue it does not
> introduce:
> - [Critical] target: out-of-bounds write in
>   target_emulate_report_target_port_groups() [1]
[...]
> When a concurrent configfs operation attaches a LUN to the same port group
> between the size check and acquiring tg_pt_gp->tg_pt_gp_lock,
> tg_pt_gp_lun_list grows past the validated count and the loop writes past the
> end of the mapped command buffer.

The race is real and predates this patch. The synchronize_rcu() removed
here runs after the LUN is already on the list and does not order
attach against the RTPG size check, so the window is the same with or
without it.

It is fixed separately by commit 7af18ae6b84c ("scsi: target: alua:
Hold tg_pt_gp_lock across the RTPG size check"), which takes
tg_pt_gp_lock before the size check and is in 7.5/scsi-queue:

https://lore.kernel.org/r/20261111-bug-target-rtpg-oob-v1-1-1c6b9cfb6831@linux.dev

Thanks,
Qiliang

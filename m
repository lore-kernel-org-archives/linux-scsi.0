Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626701;
	b=08DOK227Zi2dMY+sLnnsPp5fA5KAJDiMFyOwJKCz6JEoKWsKutwPTTpAvvfulhN44ULK
	 KXxASoM18qJdnaBAlPk0YyN0HMsgUX+WUJeAGqlXNdD9ihvnbFO5o8luRSHCgty2X+uBw
	 B0WdXpnLbQTxEqr4XdtjsVYuM6E3PtaYGvHbPJ1nk+Cx+jfHxydOzwRRXkmfwukhhWYki
	 PbQdgQ9ujesjqdImWeWNVuXcsWepClu82cvCxaXi2YZ37N4OBQ8XnfkbTuOBrVQbSK8x4
	 6ZIKoqjkhXUIM9JgcRuZCEaSr5bVD/yOQT2obfPDS3KlJIHYHfHWcOQbB7gHCyvPspA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626701;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Change-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=edLx7lGGe14qpXVuK5PEdCHX4uLR1UMG7uiWOf/YRqc=;
	b=rL99mADYKcbKqiXUoZZa7+CmgQv7K3Uz7hWr8QHkc8hu0mERPENXwQwLOgrwP7y8181S
	 0WqgVfxmlTUnY+Ki1EvPXBJDnl+CE0tDADvQ+v2o4MoOCoVQQWZwUVT1J+tUC2Wea7rBH
	 MGYVU1TsF8VUJgXB3t1S1JpzVrFBpmSuSSh7057Czwi1N9gC0mJfSBwL31SZFYynaUXna
	 yljpZTrsb8OrLFXa7lDemyIMKYW+q0jORUGG5Lv+D1dwOoEcJ91crs0P/sPWwg6EeoPaY
	 7B4ykhdMWeahK9fGQPKL+dIoJwSyKh3NcUUuh7He23JbF0+hNRy7q8aegHV6gR2OvNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ARigwOsB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CvaXOq+r;
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F2F3606A69C
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 20:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F2F3606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ARigwOsB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CvaXOq+r
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailflow.phl.internal (Postfix) with ESMTP id 5BE6913808B0
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 15:44:59 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Fri, 18 Dec 2026 15:44:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797626699; x=1797630299; bh=ed
	Lx7lGGe14qpXVuK5PEdCHX4uLR1UMG7uiWOf/YRqc=; b=ARigwOsBvjtfT36RR9
	yeSqGJAcg70tdBmLhhqepypLX3LbvdQSVUUUCJeQfDw3ailn1UGwUuyH6y9V0Kgm
	CKpXtl97LiSblxAgf/UmKxGsg+UORTo8Kx9lrOqJDGRilyLHTaceUpmsd/5aoe6g
	Gu6uqeFzPC4ll5WrL9LTLWgbX0VNMeU04s+t1g4YFUz9mqM/WqAhsA6DT5Dgx2pf
	ZkWxTG+zqWzaWX6qLjUGCVgRlpWAf2yqXlaPR9T5beLK4XL41rmC07Gz/gxeIf9G
	xfGUUPFjzbMmux9Ne1Q2/gW82TIgwsryoFKh5dSx8mADJGC7xABKu9JiYhQccSaC
	p+kg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797626699; x=1797630299; bh=edLx7lGGe14qpXVuK5PEdCHX4uLR
	1UMG7uiWOf/YRqc=; b=CvaXOq+rf/4yO2hmULSSH0IN7XaACE3dDrSALpAiDkwU
	A0q1nXw+RK6fnCyoZsyZwp+Fh3VORgLzVvsQXjCmiPUB+OUK6SO1AqPxAfyJEEww
	dajy9Xmo+U6SNGIlphi/DgzBxv/4B4fBWVggyJ4GvrZPdy+7pvKA5YBeG1bqrOPR
	p+G55TiOnx+6G2d0/YHp9Hy71GeGXLbdte3bno4vNSHIGubRB3CcsMtRs/O3dYkz
	XF6JUC2hNdIdETUDrs3U8VXGEHEVbjind+zn8I4yqX9HwN3kXpAowuM30hmFDMPi
	6EImCKaKp+ZSlwy4yaV1YLlSRP4iQ0J+eYCvo7sa1A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797626699; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXNjc2lAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Bz+TnZQ3XZ9W7NeJTJu4t65pSD226Ndtl/AR2Zgfe5LZtDG
	i4omJ6AExwQNy26eXa+FKBfZUZ17EJy0GO1npuThwtuF+PKHtXj2xT0bsuY9IacH
	Uqf4HfzxjHtQGBzuH14cK7E+MYhRoOIVBZjoij3qTED7rpyLL5CggC2UP1nYlLxq
	XT3l6OYvjpvJSaO26i4T32F2pKB/RYPnm6Z8z0joRybBHWcP1xup0dS0kZLCG1y4
	p3rmT9VO6OA+GEfOMLgUOgk0rm8S6T4KmJDYU1nVCnZgZo45dKv+5R21QYt5kPj5
	LLO850EYyd9+BDxRreGvJ34tWB8NR15z+0emv1g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:XywpT55aVdp2rhl/CeC6+lDVkhde5RDKKwpy9KZz5sg=:T48FjPt7eq6sKQ71A9W7ssuLm4qLDDvNNnXJG5c/ZGM=;
X-ME-Sender: <xms:Spsla6e-uAavOb7zrH02lB3Zc53BDnqN9WGXkZ--Hu3APT5_AjMnDA>
    <xme:Spsla-4PjY71HAZ139wO0m409-P3nt8LfEKEuR8DB5Uc6dvtUdPltRlswCT1ZhXXT
    AydeYBrgVXzdMZOleRKgk23VsoNz3oFTLxkjXfV89NKCrrVB8ajlyHO>
X-ME-Received: <xmr:SpslayJPh467UMBtVQTo3t0KpkSw4vs32qyAtanVY9c7vl6j6qGkIL0ln2HabY_IgXy1gs2H>
X-ME-Proxy-Cause: dmFkZTGPkjAYD8hjcO7VKh2CJnAtW2j2KTOCfmYwT0N9LCkzv+ZYwE/LY2TFsX32uZWSDh
    OZ1tha+T6eDy1NOfHHIvVtZ49MWDd1+BWQXWhqSr2XwjzLtNxR5tM9pja2ozv7LC/p4HTe
    rxjHJGaydGCztNlTMLH5+Qf4TiDpjJQH9fzyzzV1EJqBqBHlm4xrrGXMECf9Q8w9DSTUU2
    6BCKXYm+Xc3/7TAXD8Vpv7jpqZy2LWlGZ6p+3JKavamr+ZX18bCahtr0jgzvIT4xf7Ta5A
    Sb7RGinCsID7Y+fxxfhEpG8pZvUVO7L2bGUGhHYGlOMcoLXKq+ohj65KTkyCGFuHzxdflZ
    PS8fIIYi20cKWSn4mRzHZTxJuDMiS2DdUs8WvY9IonRn0TfpxyI8e4xae4SI/jm+IcQ3LN
    JqGrfXANYGhOyfag8qdXV++Dq88T4BF0HYJ6ijeuvPd8LeAsQAjJiDDK/2ahLTixmWxgRM
    8uCjt8LGxyzHkRzAjri9XUzJtdmoxTCyggBsGbg8gxJhfYbLZUfxSoUoBoEHWNgdz40cxt
    bZGclt20T9LkfPDQ6XwLY8VuYdNFVOoT7ZlpQJqJjHUMyRwP4TMxwa5VT4CsNZ9TJF/Fwg
    vjx64XgytPsuImYsuI+tWh0RKmrTo1fxJJSGdWOO0nHac+CrUNI3WZOSNo5w
X-ME-Proxy: <xmx:Spslay7ZNU1vDiurSuEhROq0wGPn25tYIyFv_6NfsmPF2dk6LjzOFw>
    <xmx:SpslaxbsE6aRO63i9VIWIj7YfFjJoHEUD8wxpNfhYZ1hxFuOOrg7Yw>
    <xmx:Spsla5zg-bY69RDDj_8wa_rSaawEIfFoVOIx_aiRpKPnrVquhOLgcQ>
    <xmx:Spsla9OJt1vCDsbSKOX8ISrieoskIMccySIfLnRwOlpyYJGVTBx05A>
    <xmx:S5sla30tLSu-U4QYfIBqhl0BOFPaeP7cp00xlUtziR2E2d9WfPA5L1WB>
Feedback-ID: i236e4a9b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 15:44:57 -0500 (EST)
From: Josef Bacik <josef@bacik.io>
To: Jens Axboe <axboe@kernel.dk>
Cc: Christoph Hellwig <hch@lst.de>, Alasdair Kergon <agk@redhat.com>,
 Mike Snitzer <snitzer@kernel.org>, Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>, linux-block@vger.kernel.org,
 dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Martin K. Petersen" <mkp@kernel.org>, target-devel@vger.kernel.org,
 linux-scsi@vger.kernel.org, Song Liu <song@kernel.org>,
 Yu Kuai <yukuai@fygo.io>, Li Nan <magiclinan@didiglobal.com>,
 Ni Xiao <nixiao@fygo.io>, linux-raid@vger.kernel.org
Subject: [PATCH 0/3] block: don't report FUA if a stacked disk doesn't support it
Date: Fri, 18 Dec 2026 15:44:57 -0500
Message-ID: <20261218-b4-block-fua-v1-0-32ee5a629b93@bacik.io>
X-Change-ID: 20261218-b4-block-fua-3fd02455a1ec
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hello,

If a dm device says that it supports FUA although one of its disks doesn't, the
block layer flushes the cache of that disk after every FUA write.  The file
system doesn't know about these flushes.  If one fails, the disk may have
dropped everything in its cache, but only that one write gets the error, and the
next flush from the file system succeeds.

I'm changing XFS so that it looks at the result of every flush before it writes
to its log [1].  That only works if it sends all of the flushes itself, so it
goes by bdev_fua(), and that has to be right.  Patch 3 does that for dm.  The
downside is that an O_DSYNC direct write on such a device now flushes all of its
disks, and not only the ones that it wrote to.

The other two are for places where that would make things worse.  The iblock
target drops the FUA bit if bdev_fua() is false.  That's a bug today too, on any
disk with a volatile cache and no FUA, so you may want to take patch 1 by
itself.  And md doesn't return an error if a flush fails, so patch 2 leaves it
the way it is.

bcache always says that it supports FUA as well.  It sends its own flushes with
the journal, so I left that alone.

I checked dm-linear, dm-striped, dm-raid and md on disks with and without a
cache and FUA, in all combinations.

This is against for-next.  Thanks,

Josef

[1] https://lore.kernel.org/all/20261218-b4-xfs-flush-v1-0-3456d4e0e42e@bacik.io/

---
Josef Bacik (3):
      scsi: target: iblock: always pass on the FUA bit
      md: keep reporting FUA if a disk doesn't support it
      block: don't report FUA if a stacked disk doesn't support it

 block/blk-settings.c                | 14 ++++++++++++++
 drivers/md/dm-raid.c                |  3 +++
 drivers/md/dm-table.c               |  4 +++-
 drivers/md/md.c                     | 19 +++++++++++++++----
 drivers/md/md.h                     |  2 ++
 drivers/md/raid5.c                  |  4 ++--
 drivers/target/target_core_iblock.c | 10 ++++------
 7 files changed, 43 insertions(+), 13 deletions(-)
---
base-commit: c94765da19fccd60a0c823f59de15c9582b643cb
change-id: 20261218-b4-block-fua-3fd02455a1ec

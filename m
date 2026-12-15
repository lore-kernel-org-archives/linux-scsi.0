Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308058;
	b=tGJS7VGKJ86ZsznNcOy7J5FfrmewdjwD7dw7NhWT9cQKdcj6jG9hvtTG7dRDu/AarQh2
	 ZLYXmELyZPP7jxIMdQhlql5nvtwXFHOO4Hl855+vhyX3vDxO5vs5O9wXzy2ZCn9nhvvrT
	 pOQGfRFBN7pFHYBFwLSWaf/79CpOWIzEkq21H+vVDyAKZmd3cNz6ZRY7JrhJryH8hGGcF
	 tAgOvhRCt+W/H6FRVIXNgJ2pYqSp5ahfbGwc+Z2XikQ6qNhXyuNnRtjb9urnF6Y6JhUBF
	 NjdC8L+UJ6wUxukbULrqyZeuh8TaSXRIAhZXDch9WPi9F5ieg5l4vhYBNdIWCU/dX7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308058;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mAQjI8MmSXAxVK4pSUiXZ8K/cEHbKEAiBxlL1rx1w24=;
	b=OH2rcL47th9A4g1BzD+wRKx+kBsfzRPUXyZ8pQT1l4YQcCbH7vBxapYJymUhmkCPuhsN
	 AOl9UWSmseil9b/DSLQVikJcyZElWmPdN961vph5IV+3mKkCn1sbYZz3bZq8IZrgOrsNS
	 z1j2UIpsJzgziqrJGHXEkH0OJnRVkk9n4HqbVksRQLT2qMAml8oCh8rTDYF8E2ESiIevf
	 DNYmtSv51hRnaKhnPTNHQggn/p99ew8qA3OSJI8rzHJYy29CkS+2XiaYxmPDAYW1GKioQ
	 TaJhv4Ki8OPW4dcUAjwM6mb497HveKQ9/dvaQaH0I7AOVEAX7h+BrNm89IoR19rx3AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j47Svojt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46B1606A31F;
	Tue, 15 Dec 2026 04:14:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j47Svojt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 935871F01564;
	Tue, 15 Dec 2026 04:14:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308058;
	bh=mAQjI8MmSXAxVK4pSUiXZ8K/cEHbKEAiBxlL1rx1w24=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j47SvojtFX3/qQ1c6OwlgZCE5DI5sXO4UBSoJdOAUo5oHBMerr2uP9ixSuvP6jfdp
	 XBtLeblbcQVfl4FW429MQ4eCNXese5nmAvE3SEWzhztEM8q4HVISfnshS7l2aa33Of
	 IDFVTsvsdiOfa9ICdq8VuLmG9qCD1iyZpJuDrfD9CUhJGcNRLLLIwHyCM/PvTkPwL9
	 JnMlXcZIYEHNtyIWvoNNAqiJJf3Wf0xyQ6Ic+o13GtDzkvMHUaCRUg96yGXVJNOZya
	 ZggwWxKkOfzl0CWzaxN5pZF24GfVI+Ndarcqa3Hri0eb14ZWYPdAxBO2NyJvfxiSLt
	 0t43mH0NYOwPQ==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	Mike Christie <michael.christie@oracle.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: target: alua: Free target port groups with kfree_rcu()
Date: Mon, 14 Dec 2026 23:13:56 -0500
Message-ID: <179730176503.1442515.3121474301110991691.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111-bug-target-alua-free-gp-v1-1-d1e692ae8694@linux.dev>
References: <20261111-bug-target-alua-free-gp-v1-1-d1e692ae8694@linux.dev>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Wed, 11 Nov 2026 08:47:18 -0500, Qiliang Yuan wrote:

> core_alua_free_tg_pt_gp() frees a target port group when its configfs
> group goes away, including the default group of every device when its
> backstore is deleted. Readers of lun->lun_tg_pt_gp may still hold the
> group, so it waits for an RCU grace period before freeing it.
> 
> The wait is synchronous, so deleting a backstore spends most of its time
> in synchronize_rcu(), which adds up when tearing down many of them.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: target: alua: Free target port groups with kfree_rcu()
      https://git.kernel.org/mkp/scsi/c/d85004770c16

-- 
Martin K. Petersen

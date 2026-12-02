Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178739;
	b=GZpnx+BV9Piggvsx7qMhLjylul82PhVY76CgBTSEIj7RdhAcy8JKPIuJxiRZmXGOr9x9
	 dnjHdsra37ZrnTlUObqi+Oz4vUmZs6Fa2ltf4BB7nXf/faFLYQda7UZaYVh0BjEDFshua
	 svmBEmNE6Ql1WuYOvB7nHToEYjh/V6tYQGLbd11IMYHvJ973NKT1+R0SGZ2qQ04SS9DJB
	 OVz/uqFdkzBMQCw1UCdDXn/lqQ0WqVdSwAqEBmVIVaiKwHY5yDhTCY661BYsp9+SUd/zz
	 P1jLA6lycccPQc6wKOm3stHmcs3UWhu60yf+LlkFP99ZxV2rHRMlvty8dKpwkYokRzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178739;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nB9UsfbudPM3cHppFL6EQYEi2pALy1lJuoS8pRKyoJY=;
	b=h7r8TsZyIP6zCgZ1zlmiDdD7jIB8YLTM3AkM13I7yZvIvoE/qjxmdWRwEyWysXSEk15B
	 0RwHqhFjM3ngnECnOi9vU+RWLFujIyARwORz4MNjC4NhegaHQjSl6LOTR9OD1MM71xh8+
	 g/k7CMtjC+GUb5UucTYRzPYHXfZiiNuhHTuzqXltObu1a/em1kLfsLDSV+MekqDy+Fyax
	 2ajmMNdDIjBX+J82W7S7IXZqkqGEwL5vL/L8EqYqlEIAqhI2Mardyr4sBXta6qqWDnZPK
	 kEI6cJpKrYh3r0f0n2BhfN3Ki5XSPIUd2fjI7HUt+SLTyV9vUXHPfq51sUUOY8ZOkTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Wur1OuBG;
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B390606A339;
	Wed,  2 Dec 2026 02:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B390606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Wur1OuBG
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796178729; h=From:To:Subject:Date:Message-ID:Content-Type:MIME-Version;
	bh=nB9UsfbudPM3cHppFL6EQYEi2pALy1lJuoS8pRKyoJY=;
	b=Wur1OuBG4rnOOY702nSvic+45gH2Y1vaXQJPgD3C96iMctNCuv03EjKlxD2nQvVgkiim9nztuA8MAONvWx6BIvhw+KIWo0iJo1U8sdzImjdcnEqUZE6hlWMjaID+QBRq6XkQfehTd5QPgGawfLy21aLIxGfnOXeIXP6fciPTj2A=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=zoutao@linux.alibaba.com;NM=1;PH=DS;RN=4;SR=0;TI=SMTPD_---0XG5ifun_1796178728;
Received: from localhost(mailfrom:zoutao@linux.alibaba.com fp:SMTPD_---0XG5ifun_1796178728 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 10:32:09 +0800
From: Tao Zou <zoutao@linux.alibaba.com>
To: Bodo Stroesser <bostroesser@gmail.com>
Cc: Martin K. Petersen <mkp@kernel.org>, linux-scsi@vger.kernel.org,
 target-devel@vger.kernel.org
Subject:
 Re: [PATCH v2 1/1] tcmu: Fix inode use-after-free in global data block pool
In-Reply-To: <b58202d8-8030-48e5-a8aa-3fbedc4c85aa@gmail.com>
References: <20261127023346.37933-1-zoutao@linux.alibaba.com>
 <20261128132934.11219-1-zoutao@linux.alibaba.com>
 <20261128132934.11219-2-zoutao@linux.alibaba.com>
 <b58202d8-8030-48e5-a8aa-3fbedc4c85aa@gmail.com>
Date: Wed, 02 Dec 2026 02:32:08 +0000
Message-ID: <179617872802.63872.11282630839952030646.zoutao@linux.alibaba.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Bodo,

Thank you for the review and for adding your Reviewed-by tag.

Best regards,
Tao Zou

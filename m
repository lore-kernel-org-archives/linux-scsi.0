Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308063;
	b=Hf+mSteca6t03ddbHeHQEKCyOsw4xUBFnsQ+mutmC68C2uufo9JAmlyMlBOe+IxnVvBu
	 akYTklx+V0OYUjOZWe4pm/ZvghMqTaW684/XugbUWuWCVaZX5IBXf+sbDXkPj31cD0Xn3
	 cqYVtqzeQZlOGik6VlmI6s5Zg1JvQ6XuooTltgFJTsCTHaK8/fKvmAyuniSA5tLQOO4tE
	 aJq/4dh217qaFbYPF3rQRZ6/W5rYuCT2EnmGcpaFE0VQwl1taQhpeulmL+hYT8wVYuH9s
	 9bIt9+MIosnAXpcPH795gy5v2SlXvLETC0MXy77S4NA84pGRp+zwD1iXpoHpoCaFcxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308063;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5RZD95L5HndhXWjncnhqtKyHsc1D8k7URr2qJ76CSAI=;
	b=edRTYw0tRnjadZ8QhuULrr/wkHqQR2w4KqynITv0a3I9QJeh/oS6egRYVjIEPoJotjTz
	 G6WIgdcX6p5eGORQnTPOV8u71ED5FkxOMV6qm3mBFhiW9Z7pHZiewQWWSzsonS/HbXadq
	 Y02v74qF2njq6oUn9hv/vOvHaj8qiJgMPCHa+JLdnIOkQTHrbb4BPbDwtmivlRXadg9vj
	 VmMx9NT0HgewwwibFPyudtSoEfRHQKO6jY1iCq0rmp5tC1i5Kz7ILlDcYngGcgp4vgJra
	 HXa6H8P5jMZistEQ9EdRGwlCtlHM//A8b1yMdqt+asTt81eOJ97w/P2zAmp/WZ9L7NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7r5YwJt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81BBF606A684;
	Tue, 15 Dec 2026 04:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7r5YwJt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F73B1F00936;
	Tue, 15 Dec 2026 04:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308063;
	bh=5RZD95L5HndhXWjncnhqtKyHsc1D8k7URr2qJ76CSAI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z7r5YwJtqgNg7K03+6hgDMyDJJ9SY5HtW6dbKjtXg8HfKWE1/vrV+Zz02TKa//T7x
	 sMaHrGWq3ozuIbXRZYHTWSNAToeaAst4VALXGxIYyW192Kjy6lKSu/c1M+FHuYT55Z
	 6OncvKc7DMWZvWZsQ0qWC2pR8UBLzKBnlpq8PWmdiWQ7x9SadoF3b2x967siJ4DE27
	 pV7l9s5yt9U20lAG21koyr82d77kAIm23+2c0bg+0C44FqrpqiZ7Vjgc2SuK2kB+bi
	 ksZajhIg9M+bbQ3k9RHntj/3o3M121+ZfN2/O71ZRl2pcunizDTEn8/pLE4pg854Ji
	 nD87GldicLckA==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	John Garry <john.garry@linux.dev>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Douglas Gilbert <dgilbert@interlog.com>,
	Tal Zussman <tz2294@columbia.edu>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] scsi: scsi_debug: fix protection information for writes
Date: Mon, 14 Dec 2026 23:14:00 -0500
Message-ID: <179730176502.1442515.15696443267727360843.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261110-scsi-debug-pi-v1-0-539829902b3a@columbia.edu>
References: <20261110-scsi-debug-pi-v1-0-539829902b3a@columbia.edu>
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

On Tue, 10 Nov 2026 13:28:53 -0500, Tal Zussman wrote:

> With DIX enabled, blocks written by WRITE SAME or WRITE ATOMIC(16) on
> scsi_debug fail the guard check when they are read back. A filesystem
> made by mkfs.xfs on a previously formatted device can't be mounted, and
> xfstests generic/770 fails on XFS.
> 
> The first patch makes WRITE ATOMIC(16) verify and store the protection
> information it is sent, like WRITE. The second patch generates
> protection information for writes that come without it, such as WRITE
> SAME, as a device formatted with protection information does.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/2] scsi: scsi_debug: handle protection information for WRITE ATOMIC(16)
      https://git.kernel.org/mkp/scsi/c/cdf6fa30bea1
[2/2] scsi: scsi_debug: generate protection information for writes without it
      https://git.kernel.org/mkp/scsi/c/6949665a1d4a

-- 
Martin K. Petersen

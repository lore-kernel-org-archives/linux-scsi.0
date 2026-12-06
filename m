Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534376;
	b=ZmxdbTO/AyGB+y5ZRu1iORnWc6RBbDSNVgdIqWqxhNpFzg2d0l1jJ/EUs83f14dnOcj3
	 s01C2w14Dg+P+prgXsO6M3ZsgIKg4XpQ3bsP4CQyXTF2hLT9qmscLh7zBi3Lhlj/OVlTl
	 0vCfZ3JfJATu9dAFDffXjXNvVV98YNyKazGwIfEcKo+oz7wAwD3qKTAxdlKIPDEwYMuY1
	 82Ozyw2umnX+XwPe8qef8gQs/9SdEUSZvjjvyVVCLxc+UUz6LrK+JIz5W2YtDhhiK4tdX
	 1aT54uVencm6ln3dy/o5LQfFoxzGGbal4jH5mum48ltse1nA02oPDQRYPmXWW08LSUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534376;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AvCFV4WEBC9k57VSNJIvjPxlIMKDCPp5vdpIni5Kc2s=;
	b=ErK5vIeF8nmeJrknArDxJZbwU3KLMaZc5AsvHYivNoWL3sfAEoMACSOYhItOe0jvIjQt
	 8S8YyVUE4ajaec1HlyGj1YCEE1R+J0TmzwPFDCA6eivRuW0WOkEZFpph8DIJ3C4woMh4i
	 JD2jdYw36YxLjENYZf4uLGD0evZvIHc6Zl9pAg2DGTuo1foNWihfpf4nf3bMxdGtfMy1m
	 3I8UfI4gQF4QC/bEFuqetjUVqldd6Pq/GwQdSyzv+BdPvF7/gmSeN1q9yFZiXmm9Atx6I
	 /M6tJjngZc5H14FK6ozPQhKbvvW3lKRoYPsrlvWQbXhEjW2WzxqihNRokfB72xCYMIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l19IHYa6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CBD606A31F;
	Sun,  6 Dec 2026 05:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l19IHYa6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42EBC1F0093B;
	Sun,  6 Dec 2026 05:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796534375;
	bh=AvCFV4WEBC9k57VSNJIvjPxlIMKDCPp5vdpIni5Kc2s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l19IHYa6tHKMbgr8h0FbX+lDBOMc5od/yfoVTmF8yLSdtcFdtw6K3ORvvGChEf5PM
	 edMwGHus32k2WuU1r4Q1IwzShFFloy3QE65ayUQB7YHPAGkA1VffLUQNLKuNXhrc1v
	 yaxWdk5RxD5CdinGQHy7KEXmC3ul+6t375m1SMbElMz6ymQcIYrUC/ZSdWh28scgs0
	 xsKIpBliKFDtymO6ArHQmCXTdXJnkb9XYAXskbHD080AtdwZIbFlXw0jcTlN4xrjer
	 4NosgckINymuPvLk8Z041ct61icJmlitRsNvMbycnVkucaRcAP7YRHtC0D6qDKmYFa
	 9CQOBmRM1WQSA==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Bodo Stroesser <bostroesser@gmail.com>,
	Tao Zou <zoutao@linux.alibaba.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: Re: [PATCH v2 0/1] tcmu: Fix inode use-after-free in global data block pool
Date: Sun,  6 Dec 2026 00:19:25 -0500
Message-ID: <179653416730.1235537.13453581959648247496.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128132934.11219-1-zoutao@linux.alibaba.com>
References: <20261128132934.11219-1-zoutao@linux.alibaba.com>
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

On Sat, 28 Nov 2026 21:29:33 +0800, Tao Zou wrote:

> TCMU's global data block pool can dereference udev->inode after the VFS has
> reclaimed the inode. tcmu_open() stores the pointer without taking a
> reference, while delayed unmap work can still reach the configured device
> through root_udev after the last UIO close.
> 
> I reproduced this on mainline using only user-space configuration and I/O.
> On the unfixed 40212b29a6f718d4e7fb3275cede181cb8e137cf baseline, the
> reproducer panics in down_read() through unmap_mapping_pages() and
> find_free_blocks(). An earlier mainline build at
> 4dce97c6c265544342e716e62fd24bbb232590c5 produced the same target panic in
> 10/10 independent cold-boot runs.
> 
> [...]

Applied to 7.4/scsi-fixes, thanks!

[1/1] tcmu: Fix inode use-after-free in global data block pool
      https://git.kernel.org/mkp/scsi/c/bcb67621a580

-- 
Martin K. Petersen

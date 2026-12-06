Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796521091;
	b=Sfpwv+YuzBXhrLESj+gBUXB05syAePe+fGlgVj8Ttaiy1e7ShJdhSKMBBcSGS1ZqhZqB
	 ICanfRVbMgFm1atLnu+Zy2jTswYFFJDETcVdKPTFP+Fr7B+4x2wonuL2v/inxsYT+O6Tr
	 zlq+F0J9OkO/uby7GvO7CYU4HQzQJ5OYGBLFAPQy+cCotxgbPiEC6eTc7lqlOEBHAk55T
	 QDreG75lDmFeHpV3H0HswFPF3dPQxb/cLOX4sK127eyVyXcnlb/7o9aMiigs+PdIxcd8n
	 ks8X6Q67AYnwbCI97fpNmYZbgmkW+wMPIW5Io5TntQnGtuEkgz4zLy38LExR1zALzdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796521091;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=tqGb+GS9FQzOQLbJxX9DCZwU8mcGgzg645BQkbV3nSE=;
	b=rY5dHDsHY7HJhMTBnjmbewRDZiWkRhW8zxALgolcarM1VtT7Qs6QZBSJOXMUIBbdAfFC
	 I81yg9eBL0CJSRAP6JWL7ZDY4tP0Kyx/ZJiN2lLf7D9+vLCHn2RnBZXxIW4HN5IFuWTZW
	 KuWEXQLMBWKnniulsq3RNsdCHmMjnoPVaYjuWqs/YsCFkufKD1InC2ShFdhz/vSVIVm45
	 0L/YC30HM7seyzBhvStHy/1bFskN+ap/5ZjUVuBao2onyRsITimB3Xs6qpr0oR/ByyLe5
	 itMePKhXI+Cuf9QCzS2Eeb+syr9VYdcBOB3D6nMpCTUGYD9M8CANsIjLoKmFbSjk8yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NxwGkB/N";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52C5606A31F;
	Sun,  6 Dec 2026 01:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxwGkB/N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17AF91F0092B;
	Sun,  6 Dec 2026 01:38:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796521091;
	bh=tqGb+GS9FQzOQLbJxX9DCZwU8mcGgzg645BQkbV3nSE=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=NxwGkB/N+7bU02iMJRT+ORSEx2tVREQFozkdDGl5asmW7FiBKCxtIR/MC15x4wDFy
	 et5gKNyOFhx5Emnsz8/dwoUTNhVZfaScUXNzfnWTKKMVNsA5af0NBG+71GZCWxocO1
	 7y5d+OFsWj4Hi2bckI/5zYk7JSWWcDcOtUFOA+IFC8kiYScDnC0plDmEsyU+qnoMCx
	 c8RRcQPi3nLTHHj+YmL1rPHfSq+JLIt+faKIUrr0Ww+vzt03GlqDgmJB3QWrGwzxQf
	 Kx/CEyLl1WY0doBtyviLagUEs/bmpvK1j7oJV3+fwnZGSnJFhNTdO325UizBoAMueL
	 XVi/ktfARPMpQ==
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: "Martin K. Petersen" <mkp@kernel.org>,  Mike Christie
 <michael.christie@oracle.com>,  linux-scsi@vger.kernel.org,
  target-devel@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: target: alua: Free target port groups with
 kfree_rcu()
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261111-bug-target-alua-free-gp-v1-1-d1e692ae8694@linux.dev>
Message-ID: <yq1wlpndwbe.fsf@mail.kernel.org>
References: <20261111-bug-target-alua-free-gp-v1-1-d1e692ae8694@linux.dev>
Date: Sat, 05 Dec 2026 20:38:09 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


Qiliang,

> core_alua_free_tg_pt_gp() frees a target port group when its configfs
> group goes away, including the default group of every device when its
> backstore is deleted. Readers of lun->lun_tg_pt_gp may still hold the
> group, so it waits for an RCU grace period before freeing it.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen

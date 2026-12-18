Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607875;
	b=KJKW1GdfLLC7p3ns0rVbXi/NlC/ew52A4lf5xh7Q0VodQJULB3eoaNMoQGcU+SkYdgzx
	 EGq8pxh9BJr1MCe+BvHc7AXdZdeYMINjhIL3HpGq992fs3SzJmhSdO+4tswHv3oUMxcV0
	 +IpO6y8CtGhLaN7K4QDtxauU88z385MKlWYcooODHD/9pxKmU61sT2IW/PIariXFr+O+2
	 //9I6h/OKoiwN6JC3OsATz3vKb04LnkxbS8Vc8XTCDFJS62W63wXgebiyVYOUZGO6dPK5
	 fXNu2Erg8krrK/f0QdkjSP7Jp8wb4N85irtJ11YeqLKA1q5F/1boYojFiKt+EIi9yRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607875;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lxuU4anymrww/pwLic+eqCPyPbwq0oNrwi5pbCRjRwk=;
	b=RbyqI6F7GPG8VOujThDBuLpIUpjA60ZxTmG6S1/ChSXMNmqruvT9kQe6AEq0RryFdVAx
	 tSta7ahHzcIA6ePe776eBl3IKCavi4JEsaM8km1tLUDtUbhW2H0bnZJthf196hGdqcpX3
	 7bbYd44+rlOD36RqNce8EcG1JHLNm7HN7MQW0sfneBoWXtG5nqcq0zcVYCKesWQd9sg9p
	 ub5kc3d3bvf1Jk3b/6Qg2u4E9uT2um45IDH6WO+bY9J/b7VOIRl5UWdJ+jcCdf+SVzewY
	 /6ZFE3CtisRr4VOaGHZu2k+AmxWcKFHPeBxQ4m14EmKOADKYhwP8iVk5Y+D1Zev7kzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdKhYF8D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDF9606A339
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 15:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdKhYF8D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08CBF1F000DE;
	Fri, 18 Dec 2026 15:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607875;
	bh=lxuU4anymrww/pwLic+eqCPyPbwq0oNrwi5pbCRjRwk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jdKhYF8DaXZc+69hNjW0jB4TbQyVvCDcdsiI2xLN3EZxoU1xEjJ9+0xyb5sA1PKkm
	 tQPbYkTp4MorvDfLD92VrSzdXEnTeOdwUX+WlPOvXMXarpJqf6iw8IWlKjfjgaCSAq
	 wqBx/w2wC0wR5cG5nSqvoim7rPH/kq5GcsWLkqkPPoeGMchZdRHMA++msbTc24vEn4
	 U4GVr/VAdXkq/hKyPnNoWykJp0BM+71swRjjj7yBzP30k9a3thRNffcfDYim6psM/y
	 EA44MwqzFDW9KXyDn+rpOX67Bcn96SLJoz4cikUPfuDJnVQiq+cIb8fx2W3avD/a3t
	 mn6KnaRU6Zgew==
Message-ID: <sashiko-outbox-278026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: ufs: core: Clear clki->enabled on clock enable
 rollback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261218-ufshcd-clk-rollback-enabled-v1-1-ab2166632ab6@gmail.com>
References: <20261218-ufshcd-clk-rollback-enabled-v1-1-ab2166632ab6@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 15:31:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: ufs: missing Fixes trailer for ufshcd_setup_clocks() bug
  fix
--

commit e1b9a83bd29eeb59d9dd0f7054fb03d1da02ea9e
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

> scsi: ufs: core: Clear clki->enabled on clock enable rollback
>
> In ufshcd_setup_clocks(), if clk_prepare_enable() fails partway through
> the clock list, the error path disables and unprepares all previously
> enabled clocks but leaves clki->enabled set to true.
>
> As a result, subsequent clock disable calls will disable those clocks a
> second time, causing clock enable count underflow warnings, while
> subsequent enable calls will skip re-enabling them.
>
> Clear clki->enabled after calling clk_disable_unprepare() in the rollback
> loop.
>
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

[Severity: Low]
This looks like a bug fix for the clock enable rollback path in
ufshcd_setup_clocks().  Should this include:

  Fixes: c6e79dacd86f ("ufs: Add clock initialization support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-ufshcd-clk=
-rollback-enabled-v1-1-ab2166632ab6@gmail.com?part=3D1

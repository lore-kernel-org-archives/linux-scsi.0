Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305040;
	b=36cj9ypCymH5i+WeHStoCMT4sufGBZO9iMbXUpRL+XqJFaquQusIMLYvoJIiKd0wHelY
	 1AhzNxcpXX/OpKtMss11gdLOhktKk1sKBZL4p6gMhQ4DM4UxhXoq66gp6P1le4wxfV9wV
	 QxWY8fzVEFED4NPCbul1oBTgfps6WIIK3WU/hZsOPijwk/p0ljxaX/0B+Fz7XUbVT0Eb/
	 mMe6SswvcRxiB0HzxO1MHSVjAJyoUk3k4LKbyOR0y1cUEUfrzoq7AKhhS/gbbjj5EOWN3
	 BtgGJwXBgZWM0I+d77jU2nCUSxlueo6rP5roByPlf/p6zJa+szirX7tI0gnaZROE8Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305040;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=rO0xHc+JAI0FiG5G77erRG2/PuAduoOR9dc0LmCqhGE=;
	b=MpGrtsIWZatdfSd8ogl5igvI/lNcOlRCa5o/vHwfIR52F6/fTHiDeFsco3qIir9oBb/r
	 y7fZldCEI+NsoaqwqTte+yN6Qi6eCwSlnTN8PIm5N+wqWhnrQvM4FXTu2QUeFpmxy979G
	 OYjx9ImarP5tl1wV+CbP/WkJw0z32+24Q9HOUKvtq6qsORzD72D/ScXuy55axwzs6wSU6
	 ZBHc1sWUAClEnCSu4Iv5AI9oV6fdKI6SaGBN8hS9JrBQJrfudMGIR/CmvOZqb+dpsEzix
	 FwwGNtY2ZgEZpx9dOjX5yqGS9H5TzNv77I0RBt+f4U6D2Aao1jCmxxHZH23lwwqiCqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TejFdNct;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4180A606A32D;
	Thu,  3 Dec 2026 13:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TejFdNct
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D657A1F000C1;
	Thu,  3 Dec 2026 13:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305039;
	bh=rO0xHc+JAI0FiG5G77erRG2/PuAduoOR9dc0LmCqhGE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=TejFdNct1L2b/jRXDdjNDJ/cFHlJ2qySiNQWzX/o8PRT1y+4XrEE35fr1d/7ty8UT
	 Omr2bl/+3cVJdeibdiYGUHlGe0HZtnM9JS3/0kkZuF61hzlIoAJsR84hcOECZeeqSm
	 +x3dZIY7CKqCqft4YAWqUf5arcYHg7wYIC2XCD6KbfiuIZu9GvLoNPDOBnEOx8KbYN
	 QVBJl9OY3plQ86ds5zu8ne/gyMZxziucyfTW7Tf95ZKdgzXnMB1deQW5VQ12cpbapH
	 EcLRKTnu4+UCBiyEldp5MrTYhwXKr7zY1ibXG6kVBcuFotmqGiPq/RlScmJQoFiIHj
	 85kQeT4sqNl/Q==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] scsi: ufs: dt-bindings: Add compatible for SecaAU
 UFS Host Controller
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
 linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <2e02682435560e91d7e47ef5851054854e823249.1796217713.git.yadu.mg@oss.qualcomm.com>
References: <2e02682435560e91d7e47ef5851054854e823249.1796217713.git.yadu.mg@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 14:37:15 +0100
Message-Id: <179630503598.127483.12680340610308356135.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-02 18:51 +0530, Yadu M G wrote:
> Seca's platform firmware implements an SCMI server that manages UFS
> resources such as the PHY, clocks, regulators and resets via the SCMI
> power protocol, like SA8255P. As a result, the OS-visible DT only
> describes the controller's MMIO, interrupt, IOMMU and power-domain
> interfaces, making SA8255P the appropriate fallback compatible.
> 
> On the Seca automotive (SecaAU) variant this controller is managed by
> firmware over SCMI, so it uses the qcom,secaau- prefix. Blocks managed
> by Linux on Seca use the qcom,seca- prefix.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---
> Seca is a Qualcomm automotive SoC.
> 
> The Seca SoC device tree using this compatible will be posted
> separately, once the bindings are in place.

No, why?

Or since when?

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B4F606A331
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 15:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Boys/NMo
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqvMZ3Zb4z3bmM;
	Fri, 18 Dec 2026 02:09:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797520170;
	cv=none; b=MOiSarwrWPxlkdtDs/tQ42IKFQcJbdDs8tzOT+L6yg7g3PdShL0NKdG0PTv5GSJT+iaxGeYunUAeXZnrCuY5YVw6rEFz609I6MxSad1G0eTVfURUJORZ4veNbyId8Hjv2b0VJ6+ieMWg4J3mbqq2qXS0y/JJ8XdpS0s8e4I5SkfHFkDvXryJTV4YwXqO0ia4Z9xdm8f+GfV9Xu1vxJ79p5/S7rpdy4552zj42+LBqpunojYWJ0PHnXjQDR5ZrGBg66ITw+wJoA9CPga95hm11ljDOCoti7TNIulOP7c+4jvp698SnYmeKB91xXQlmXuovMZqhlFd3PLKL6dG8JIoLw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797520170; c=relaxed/relaxed;
	bh=PiFZXfPZkRu0+gYNXq3TvvalsKYHsynLO2U8UNIDMc0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=ZqWSGQwTIaBNaI0sAfp/vUp/N/wBYk0oQTw5fmd8Pwz/6J4HGPJdfbqenNbTzFaHFrKsjVDsbtJyeBubsWTKmZtPoCkSvEoDW0iMQ3qypQVXtOtJarYNAgjPF0oyFuTdDcaw+a1ksq3VomVQXAABK+yLglcUJHVPeyMKbnd0tiDbspRihwcOVfnjjzeZ9a0FjmzKtNmCAh6KFPdYEW25BwXeW0jzCKQpC8FhIgCJp666PMUEU5kHzI4CSbN8pnEEQUb8eaS7yAenB6LAuL5oooWFMr3A8bvNwiAR7JokrXd1on7Vy9qMuX9Xz8ZFOMstkskFAnqB6NXvsUeGxT9ySw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Boys/NMo; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=srs0=8p9j=ke=oss.qualcomm.com=manivannan.sadhasivam@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Boys/NMo;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=srs0=8p9j=ke=oss.qualcomm.com=manivannan.sadhasivam@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqvMY2gP3z3bl5
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 02:09:29 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D17106060D;
	Thu, 17 Dec 2026 15:09:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE32D1F01825;
	Thu, 17 Dec 2026 15:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520165;
	bh=PiFZXfPZkRu0+gYNXq3TvvalsKYHsynLO2U8UNIDMc0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Boys/NMo2QhntIYPFha0Ngxby52Cb0wjVyYKGbGD0r+gRDpEHd39bBoGz5Jy8QylK
	 YslsgAiiMDoMVBmjYLBqOrRmMtpR0KpTjOpFmQrAkI6rCjD8t2utn0tGnSTxwiiq7c
	 dEy6niNq+f655x3CJgDpuBawqixHSBI0BAIzTek4LqrRO2S//McP6EYZWEO6B7iVMV
	 /hVK59RqYp73A7boA/aBXnDsEM5laRQy3pj9lKv3gl7GsnrKxEWLP8LRWvt7z2m2vS
	 FwsZjVX+VdLrFSK3tUhep+rW5WkWeIL9qeDsFwKvO3ew1sRHPVNZak+r16XN968i+3
	 LZx8LpxbwmcHQ==
From: Manivannan Sadhasivam <mani@kernel.org>
To: bhelgaas@google.com, lpieralisi@kernel.org, kwilczynski@kernel.org, 
 minghuan.Lian@nxp.com, mingkai.hu@nxp.com, roy.zang@nxp.com, 
 Hans Zhang <18255117159@163.com>
Cc: robh@kernel.org, linux-pci@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 Liwen Gan <1006811761@qq.com>
In-Reply-To: <20261212104130.2574701-1-18255117159@163.com>
References: <20261212104130.2574701-1-18255117159@163.com>
Subject: Re: [PATCH] PCI: layerscape-ep: Use threaded IRQ for PME event
 handler
Message-Id: <179752016131.120983.5651652539958536032.b4-ty@b4>
Date: Thu, 17 Dec 2026 20:39:21 +0530
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 12 Dec 2026 18:41:30 +0800, Hans Zhang wrote:
> ls_pcie_ep_event_handler() is registered with devm_request_irq() as a
> hard IRQ handler and calls dw_pcie_ep_linkup()/dw_pcie_ep_linkdown() on
> Link Up/Down events. Those call pci_epc_linkup()/pci_epc_linkdown(), which
> take the epc->list_lock mutex, so they must not run in atomic context.
> 
> Register the handler with devm_request_threaded_irq() so it runs in
> process context.
> 
> [...]

Applied, thanks!

[1/1] PCI: layerscape-ep: Use threaded IRQ for PME event handler
      commit: 34bb50ce3411bafda7cd9011ec7867cde91aaeda

Best regards,
-- 
மணிவண்ணன் சதாசிவம்




Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 292B4606A327
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 19:22:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/GqhCnL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf9kw3Krkz3fHc;
	Wed, 02 Dec 2026 06:22:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796152952;
	cv=none; b=deiX0OxczgOce1aoRjf+0eD1HgaDRcNSe/GmF1h7dZ5iHDZk8tYLOpH6KtZS+Emd1i6P4ACXuxLYKKq7B4a75TsdYxALHmx4jQJKuoDRdQouc8Ld99bYgpmetHsCxOd5Mkh3S6pzKdyy5ssTMBtAQcg9SxxJHPhKXDEzwBqdVsU9NYQhz3j8zP8Ixfc+PMML8P9MG1XWHpLfASqnJwv5CAmTcS6vf9G93oxIHLHpMTSh2ZBbd0DEUNKdmi1S/QimTA536GiPvvQmX57HhLTDJSIs2QabX44bNvH6NRJTkwj1Tr8qeUTDPQ2NasIF1lu81tRibasyoOhO01sBhbpwJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796152952; c=relaxed/relaxed;
	bh=QWWsEm+L7k3hpsCtoMRWQ/XY8tcIZ79/uWVc21pHWYk=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=TUYUUONE8YbbhyRWnylh4Rf8NyTCVO/a4PupFlT0eTcXZMwQcR6UeeGLkK4P9mEvjTsLchVpjYNncph+0mVroVv24ql9r93AzWEYAjcT1X4pAr7hB7xJ8n6D7pa4A36J2pkm6vUPgxVXHndOuuYlvA49r1uDl2PutOG1oZH7TsgfJTbw7ur9nGtXQCctvqqq7PHLdAGql95URh6uGZYp0c9JFqih6k8HrT0o4Sbt/Lm2ur5RhGUPxwcAMvK6pp3UL8WPis0C4rqtH3b5gZ2Js6+K0lrPU1wlOnnWhjbCvfU/lyKYl2oCnXep1h8chqLQf/+Oz7lByREHprqcLwsi8w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/GqhCnL; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=robh@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/GqhCnL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=robh@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf9kv67Zbz3fHV
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 06:22:31 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 10392615A3;
	Tue,  1 Dec 2026 19:22:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8146F1F000C1;
	Tue,  1 Dec 2026 19:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152948;
	bh=QWWsEm+L7k3hpsCtoMRWQ/XY8tcIZ79/uWVc21pHWYk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A/GqhCnLHvm4haA+bQi3r6IJKucE1DPfmN4oe3EP4VtuDOstdgkVvrML7MXcW9l9f
	 dQXtVjjUwIKC6PjLbaOjlZep+XItdnZmyTHVZgqDtB47AFR9qCqgGN3sQgIi+v6PTm
	 iZn5ppUe3CLGpFfCVFtOXkZHjZkqdakayjv1+W5Q79CPyjSAAXH7kHEMSMaIe6RYUT
	 IpboTEVeLfWuILohWv10NptGmfJBgKXvP4yHnWvYDTir7G9qM+CGUjVyy2tRb3Dt29
	 Px9IzyqGbo7WjTop3LZTsiEIfjt01taWyH44qDUGAc8dXLZ6MKW1zQ+6vykD3TKcnU
	 VnhTn63g60BUA==
Date: Tue, 1 Dec 2026 13:22:26 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Vincent Jardin <vjardin@free.fr>
Cc: Fabio Estevam <festevam@gmail.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Ioana Ciornei <ioana.ciornei@nxp.com>, Frank Li <Frank.Li@nxp.com>,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	imx@lists.linux.dev, Jacky Bai <ping.bai@nxp.com>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	NXP S32 Linux Team <s32@nxp.com>, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v8 1/6] dt-bindings: pinctrl: add the NXP LX2160A RCW pad
 mux
Message-ID: <179615294580.2975946.1139966437623174144.robh@kernel.org>
References: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr>
 <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-1-d01bc837593e@free.fr>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-1-d01bc837593e@free.fr>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 18 Nov 2026 12:00:15 +0100, Vincent Jardin wrote:
> The LX2160A muxes its IIC, XSPI, SDHC, UART, IRQ, EVT, EC and USB pads
> from fields of the RCW: read-only in RCWSR12..14 and RCWSR27 of DCFG,
> changed at runtime through the override registers of its DCSR view.
> 
> Describe the pad mux as a child of DCFG at its RCWSR12 to RCWSR14 and
> RCWSR27 windows: the override registers are at the same offsets of the
> DCSR view of the parent. One group per RCW field, one function per
> encoding.
> 
> Each group lists the functions in the order of the lx2160 RM
> (Reference Manual) and of the driver tables, so a pair the driver
> would refuse, such as can on iic1, is refused by the schema.
> 
> Suggested-by: Vladimir Oltean <vladimir.oltean@nxp.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Reviewed-by: Vladimir Oltean <vladimir.oltean@nxp.com>
> Signed-off-by: Vincent Jardin <vjardin@free.fr>
> ---
>  .../bindings/pinctrl/fsl,lx2160a-rcw-pinmux.yaml   | 417 +++++++++++++++++++++
>  1 file changed, 417 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>



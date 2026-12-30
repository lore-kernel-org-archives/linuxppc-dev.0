Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B8C606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 16:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=XrKLJ2ce
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzwTb4RCfz3bjG;
	Thu, 31 Dec 2026 03:27:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798648051;
	cv=none; b=P2T9XgkIf79Yhtg+a00l++G9QlALQ3yMF826IdHmSkgJMrOA/7PCzAlWDHhegoWcBFrnqGOoQzQVO1BO5Yp7g99Z0QjRpYrHIRsXzhwfym7MqRPayJVhiZ2s2KhLvFBRMVLbvivGm+fnUzmh/bREdgHA66R6hymRUn/vSPwMd7HzyTsHFqjuO7VBTXW3Vxv4UErK5V4rV5vaJLyPR/NylR2wPXSL2YGlllkvAi6hFS9fqbW4jaPSdcn60UiC6ibBsPH2/X5bvglOJMsnWO63mR4F5S9XfOKt/QzIYzQniGJaLzv4tt070enHBtcvuh5dztzmGnZaXbPtHLp3bb/bjA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798648051; c=relaxed/relaxed;
	bh=rnKl3t2JisSecgJZD9fAM/MDWw2BG0XR+wTM1GokT8k=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=BpzN+f0StE51MRX51o6d+xk/MTVe3Y49rDxEDsyErQal6T3ZNs87ck24AJxcEEv/T/2pTjBCGloE+o4lVZt6v4xieQhkP4jbIObyWOK9o5srwnEdpYHEXdAv0Sycxmyj69lpSnQ1pYVVYpFdntIZjOu1Ctkckc0IcvuomZYeF7p/dd1w5iLvoWoeJunjE4b3g8LEx0NpGUnYx4oOjj87AxJbKk4n5inH1aPa3Vh6zGZCK/99JubynUrbkAx7ulbtn6uP+eaecDxso5kGKgUaEUmnu5wGmKp66BrWER9hQxKofg9GxJKyFZ3P5NwWveZga70oLb++XLLhUz0URfSf/Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch; dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=XrKLJ2ce; dkim-atps=neutral; spf=pass (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org) smtp.mailfrom=lunn.ch
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=XrKLJ2ce;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=lunn.ch (client-ip=156.67.10.101; helo=vps0.lunn.ch; envelope-from=andrew@lunn.ch; receiver=lists.ozlabs.org)
X-Greylist: delayed 1282 seconds by postgrey-1.37 at boromir; Thu, 31 Dec 2026 03:27:28 AEDT
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzwTX3dlPz3bgq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 03:27:28 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=rnKl3t2JisSecgJZD9fAM/MDWw2BG0XR+wTM1GokT8k=; b=XrKLJ2cerhPmRYru9t5SmLnzAq
	1NLwPipyQfS9odnGndLllDVYcB5zDoU0EG5ZEPTvstUgXOC+k1M7KmLPlZUt7fOvGYKmrjZSM5WwR
	y/2cO6/PJGAmTWA+vzkbRO6uyu63ybTYMlm63cDrhs3GIJ4+Grd1a0Q/yAvBrT3p92Ag=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xiwBF-007chK-Tp; Wed, 30 Dec 2026 17:05:37 +0100
Date: Wed, 30 Dec 2026 17:05:37 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Marek Vasut <marex@nabladev.com>
Cc: netdev@vger.kernel.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Clark Wang <xiaoning.wang@nxp.com>,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
	UNGLinuxDriver@microchip.com, Vladimir Oltean <olteanv@gmail.com>,
	Wei Fang <wei.fang@nxp.com>, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [net-next,PATCH v2 1/3] dt-bindings: net: dsa: Document optional
 MDIO clock
Message-ID: <113e9340-f8ca-44fd-b437-87e74b9380d5@lunn.ch>
References: <20261230145707.213850-1-marex@nabladev.com>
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
In-Reply-To: <20261230145707.213850-1-marex@nabladev.com>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +  clocks:
> +    items:
> +      - description: MDIO reference clock.
> +
> +  clock-names:
> +    items:
> +      - const: ref
> +
> +  clock-frequency:
> +    description: MDIO MDC output frequency.
> +

mdio.yaml has:

  clock-frequency:
    description:
      Desired MDIO bus clock frequency in Hz. Values greater than IEEE 802.3
      defined 2.5MHz should only be used when all devices on the bus support
      the given clock speed.

Why is that not sufficient?

Maybe add clocks and clock-names to mdio.yaml? They are generic
properties which other MDIO bus drivers might need in the future.

      Andrew


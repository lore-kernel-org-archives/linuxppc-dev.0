Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53580606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 16:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=c0r3201t
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzwld0CPLz3bjG;
	Thu, 31 Dec 2026 03:39:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798648780;
	cv=none; b=GDnZJJxpf3WwPKvSAujzjgYojr9wxtOjsl9PTEf9jobtSHhJqF/qL3CiKcoja7guDHiyE/Veibl2bMpQJ5Srwbpje8bj1jjM0Srqt0tVMsU7emmafpgqO1rZEdaRMg1YNN5Grc0NQowevyv4K8C7juu8zSiN48QZyGfNF36F0paOFSqrrgbLrLjpjCxNDjHoKI46KCbkOVO3c63yUICmF+SsPI02ELVlsQpYn6Vo1iuWpCvdGxwCzXBB/Dj/hFUgudjdnS9tMK8QHmcaTKeHMQVg583Icil0mr1d8ICphHII7XcL8OCJtMYD6L2OCRIg6E32PMOPVGo1/mzyX5x3cg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798648780; c=relaxed/relaxed;
	bh=A5UNmocZfKP/fcT4sqXTX42qkzu9iqwMzpeQ3WWk71E=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=b6UHSSbz1Xm9aNWJBxL+mQ9GWqZS15L5Ped8OfJCe5WgqIeuDtDNkOdx5wmKURLmYpQAS3dSVM+yPDm0M5SZkY1KISEZKGBMfPt6NW+OUdMOoOcpVaeH0pIdL12SJiXMnZU9fHLyPxYRbaPN/nEi0qIV6vmkYAiWc1SYjLooCMYLRGeMvUa+yq1syxSefn1bSn/kxcp9W1KdQ/c84fW+PrM3iiKwPEbIe33SKY6Y62X79Lv0InYeGsROW5oeRD+UgsrqKp7fqexNNDTmept7VuwrWfQRP/axY+K4qyBlH73FPeNuVSHn02oowlgQhJpC8bLwo4nJAoed1WtvRWqn9w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com; dkim=pass (2048-bit key; unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=c0r3201t; dkim-atps=neutral; spf=pass (client-ip=178.251.229.89; helo=mx.nabladev.com; envelope-from=marex@nabladev.com; receiver=lists.ozlabs.org) smtp.mailfrom=nabladev.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=c0r3201t;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nabladev.com (client-ip=178.251.229.89; helo=mx.nabladev.com; envelope-from=marex@nabladev.com; receiver=lists.ozlabs.org)
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bit raw public key) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzwlb0ZLJz3bgq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 03:39:38 +1100 (AEDT)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6021010C6BA;
	Wed, 30 Dec 2026 17:39:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798648771;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=A5UNmocZfKP/fcT4sqXTX42qkzu9iqwMzpeQ3WWk71E=;
	b=c0r3201t1OPdWPC+peTu1YjTvhkgzIlSiJZCL6anJTl8ZKENDF3CePufmPx8jv7IcQaYhD
	hMgofI9qXqYqrANx2PlrZ7z0WEcz8PlfA2khWTNZ5cAjNDbl1otGrWT4P3SaAKzNp1AzBS
	Nj3LTqAgmH+BofSkZEJ5IMT4vmaXFq/iheeAFVOLd/ewouYrZ/5tYVEDPCLV/qu+EpDt2D
	tMHbNi+m1J9VWgWQBKPolj8zSWwbCfX3+68JbBZqBqsLCY5VfyWCURxXk2YYJqB/fdnBDP
	zS0wkIcpWf0/mO293Shun0onHx5R+ejrQdGp7pNs33zdk5rlH2QemWNCOvwN7A==
Message-ID: <c146c8d1-12d0-43f6-a903-5c1e573898f8@nabladev.com>
Date: Wed, 30 Dec 2026 17:39:26 +0100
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
User-Agent: Mozilla Thunderbird
Subject: Re: [net-next,PATCH v2 1/3] dt-bindings: net: dsa: Document optional
 MDIO clock
To: Andrew Lunn <andrew@lunn.ch>
Cc: netdev@vger.kernel.org, "Christophe Leroy (CS GROUP)"
 <chleroy@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Clark Wang <xiaoning.wang@nxp.com>, Claudiu Manoil <claudiu.manoil@nxp.com>,
 Conor Dooley <conor+dt@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
 Frank Li <Frank.Li@nxp.com>, Jakub Kicinski <kuba@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, UNGLinuxDriver@microchip.com,
 Vladimir Oltean <olteanv@gmail.com>, Wei Fang <wei.fang@nxp.com>,
 devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org
References: <20261230145707.213850-1-marex@nabladev.com>
 <113e9340-f8ca-44fd-b437-87e74b9380d5@lunn.ch>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <113e9340-f8ca-44fd-b437-87e74b9380d5@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30/26 5:05 PM, Andrew Lunn wrote:
>> +  clocks:
>> +    items:
>> +      - description: MDIO reference clock.
>> +
>> +  clock-names:
>> +    items:
>> +      - const: ref
>> +
>> +  clock-frequency:
>> +    description: MDIO MDC output frequency.
>> +
> 
> mdio.yaml has:
> 
>    clock-frequency:
>      description:
>        Desired MDIO bus clock frequency in Hz. Values greater than IEEE 802.3
>        defined 2.5MHz should only be used when all devices on the bus support
>        the given clock speed.
> 
> Why is that not sufficient?

It is, I missed that.

> Maybe add clocks and clock-names to mdio.yaml? They are generic
> properties which other MDIO bus drivers might need in the future.
I will do so in V3.

Thank you !


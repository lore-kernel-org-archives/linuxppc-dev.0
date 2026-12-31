Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE962606A31F
	for <linuxppc-dev@archiver.kernel.org>; Thu, 31 Dec 2026 03:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=dfLEZWrq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0ClB4xGTz2ySS;
	Thu, 31 Dec 2026 14:55:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798689318;
	cv=none; b=D7XiRw76/JYanRkAvGZYp3/5a78+ehLdWxGfpKPMMWJW6B4M23SqrTN9tMUoNC7EP77hpbhy9HeTskUIVKwqv5PDAaxTzCwW2SCTc7OzqPmr6WYVt0pjk3jvtPjsnf6AmeqB2zkmBYNDjaHkBv1v8d/fqsPh34Ypwga65kEr6NiR5byA6K/4Y73Am8xlwwwo5yQrlQDco7EkfbbdSAU6GWy/e/FnS3xnALuOYZ2JhK0/bi/Oglr8j4/P3FcUMafnPg7FILXABmAeTpD7RFILLGGYWK8qjXSgT/YQ3lO0lcWA9bsl+DmlxU2y862I6z8Zq0TTw3+/AMn/D3eazrye0g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798689318; c=relaxed/relaxed;
	bh=J3NX6GWbCgNFDX0QX0n1PkPSruWqVWrNOp8cBeQVZHE=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=VN1w8xRXtrqx5udyRr0rVYxGcIwQ2jk7Ey2qa/C4IMTBHAx8iTHeqPxj2/y5Yo56vcrGXZgxyxNwHHbObGO77BTkayablNkqXAg+AIYrzw69CDjTal0wu23oUQM1flY2UwmdE9TQCHrDdEIt5+OcPLMSW5eDlVRI+YFcioMFfiGqNG6B5Sh6Febp39RAlrE/Z+qXwmEWg+Hbn5SrW5RiDQcrMoXtYEU5GBNX62yQuauNkt+PgydG74CWZf91zLxAHmk83tgDLps6zwahGQeSLevR2KzYgV5sDZGF27qte8seKXQFbV03KSttA1/b7XqDCLwaFyhGUIHVawW0uFS7Kg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com; dkim=pass (2048-bit key; unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=dfLEZWrq; dkim-atps=neutral; spf=pass (client-ip=178.251.229.89; helo=mx.nabladev.com; envelope-from=marex@nabladev.com; receiver=lists.ozlabs.org) smtp.mailfrom=nabladev.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=dfLEZWrq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nabladev.com (client-ip=178.251.229.89; helo=mx.nabladev.com; envelope-from=marex@nabladev.com; receiver=lists.ozlabs.org)
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bit raw public key) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0Cl81yPxz2xnh
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 14:55:15 +1100 (AEDT)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 315D410DD03;
	Thu, 31 Dec 2026 04:55:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798689307;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=J3NX6GWbCgNFDX0QX0n1PkPSruWqVWrNOp8cBeQVZHE=;
	b=dfLEZWrqBbhrDV3BLKl2AmwYPP+09o9RsLX3BY22nlPRDFyUFimKGef+VTu2X1Jnua1Tfo
	NNnToS9AQyC2fMVTJUM3xkOCBmx4BemZaDEpCIUQS4M3SM+OD/3tbMDMa7CQnnC5XfYQYL
	67ostgoSkXof9Z/DO97ltdxhLvfGxTKVZLUqHvU8z/fTRP9ODBU7nM88rZgNHhbSY6Fzil
	kpVHE2U3PiVXadcgWAzWfN0NAaJMBY24WuNVjMB44TVjfQTa+ybowoD2y9051jHQapnZbC
	/RwoklXMxDTgGsxFyJ0ZqTdq2+WdGxEXb6WE8w4qEU14hSpOBsrI9oL4/tZjPA==
Message-ID: <f1bc7217-3cef-4f9f-9c42-1f0cb90fdf97@nabladev.com>
Date: Thu, 31 Dec 2026 04:52:30 +0100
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
To: Wei Fang <wei.fang@nxp.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Andrew Lunn <andrew@lunn.ch>,
 Clark Wang <xiaoning.wang@nxp.com>, Claudiu Manoil <claudiu.manoil@nxp.com>,
 Conor Dooley <conor+dt@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
 Frank Li <frank.li@nxp.com>, Jakub Kicinski <kuba@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>,
 "UNGLinuxDriver@microchip.com" <UNGLinuxDriver@microchip.com>,
 Vladimir Oltean <olteanv@gmail.com>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "imx@lists.linux.dev" <imx@lists.linux.dev>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>
References: <20261230145707.213850-1-marex@nabladev.com>
 <AS4PR04MB93384A0C5F99B7495CD6A80B882FA@AS4PR04MB9338.eurprd04.prod.outlook.com>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <AS4PR04MB93384A0C5F99B7495CD6A80B882FA@AS4PR04MB9338.eurprd04.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 2:59 AM, Wei Fang wrote:
>> +  clocks:
>> +    items:
>> +      - description: MDIO reference clock.
>> +
>> +  clock-names:
>> +    items:
>> +      - const: ref
> 
> We already have a 'ref' clock name in ethernet-port node. So, the
> name is a duplicate. See below
>           clocks:
>              items:
>                - description: MAC transmit/receive reference clock.
> 
>            clock-names:
>              items:
>                - const: ref
> 
> I would like to designate this clock as the NETC system clock-which,
> in fact, is what it actually is-rather than as an MDIO reference clock,
> given that it serves other purposes as well.
> 
> I already have some local patches that adds this support; however,
> since I have other patches currently under review, I haven't been able
> to send them for review yet. If you would like to implement this support
> yourself, you are welcome to refer to my patches.
Would it be possible to do what Andrew suggested -- add the clock into 
mdio.yaml itself ?

